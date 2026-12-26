0055aac0  push ebp 
0055aac1  mov ebp, esp 
0055aac3  sub esp, 0xc 
0055aac6  push 0x402376 
0055aacb  mov eax, dword ptr fs:[0] 
0055aad1  push eax 
0055aad2  mov dword ptr fs:[0], esp 
0055aad9  sub esp, 0x4f4 
0055aadf  push ebx 
0055aae0  push esi 
0055aae1  mov esi, dword ptr [ebp + 8] 
0055aae4  push edi 
0055aae5  mov eax, esi 
0055aae7  and esi, 0xfffffffe 
0055aaea  mov ecx, dword ptr [esi] 
0055aaec  mov dword ptr [ebp - 0xc], esp 
0055aaef  and eax, 1 
0055aaf2  mov dword ptr [ebp - 8], 0x401198 
0055aaf9  push esi 
0055aafa  mov dword ptr [ebp - 4], eax 
0055aafd  mov dword ptr [ebp + 8], esi 
0055ab00  call dword ptr [ecx + 4] 
0055ab03  mov cx, word ptr [0x5e0088] 
0055ab0a  xor eax, eax 
0055ab0c  cmp cx, 0x400 
0055ab11  mov dword ptr [ebp - 0x1c], eax 
0055ab14  mov dword ptr [ebp - 0x20], eax 
0055ab17  mov dword ptr [ebp - 0x24], eax 
0055ab1a  mov dword ptr [ebp - 0x34], eax 
0055ab1d  mov dword ptr [ebp - 0x38], eax 
0055ab20  mov dword ptr [ebp - 0x48], eax 
0055ab23  mov dword ptr [ebp - 0x4c], eax 
0055ab26  mov dword ptr [ebp - 0x50], eax 
0055ab29  mov dword ptr [ebp - 0x54], eax 
0055ab2c  mov dword ptr [ebp - 0x58], eax 
0055ab2f  mov dword ptr [ebp - 0x5c], eax 
0055ab32  mov dword ptr [ebp - 0x60], eax 
0055ab35  mov dword ptr [ebp - 0x64], eax 
0055ab38  mov dword ptr [ebp - 0x68], eax 
0055ab3b  mov dword ptr [ebp - 0x6c], eax 
0055ab3e  mov dword ptr [ebp - 0x70], eax 
0055ab41  mov dword ptr [ebp - 0x80], eax 
0055ab44  mov dword ptr [ebp - 0x90], eax 
0055ab4a  mov dword ptr [ebp - 0xa0], eax 
0055ab50  mov dword ptr [ebp - 0xb0], eax 
0055ab56  mov dword ptr [ebp - 0xc0], eax 
0055ab5c  mov dword ptr [ebp - 0xd0], eax 
0055ab62  mov dword ptr [ebp - 0xf4], eax 
0055ab68  mov dword ptr [ebp - 0xf8], eax 
0055ab6e  jl 0x55ae15 
0055ab74  mov ebx, dword ptr [esi] 
0055ab76  mov dword ptr [ebp - 0xc8], eax 
0055ab7c  lea eax, [ebp - 0xf4] 
0055ab82  push eax 
0055ab83  sub esp, 0x10 
0055ab86  mov eax, esp 
0055ab88  mov edx, 3 
0055ab8d  mov dword ptr [eax], edx 
0055ab8f  mov edi, edx 
0055ab91  mov edx, dword ptr [ebp - 0xec] 
0055ab97  mov dword ptr [eax + 4], edx 
0055ab9a  mov ecx, 1 
0055ab9f  mov dword ptr [eax + 8], ecx 
0055aba2  mov dword ptr [ebp - 0xe8], ecx 
0055aba8  mov ecx, dword ptr [ebp - 0xe4] 
0055abae  mov dword ptr [eax + 0xc], ecx 
0055abb1  sub esp, 0x10 
0055abb4  mov edx, esp 
0055abb6  mov eax, edi 
0055abb8  mov dword ptr [edx], eax 
0055abba  mov eax, dword ptr [ebp - 0xdc] 
0055abc0  mov dword ptr [edx + 4], eax 
0055abc3  mov dword ptr [edx + 8], edi 
0055abc6  lea ecx, [ebp - 0xd0] 
0055abcc  mov dword ptr [ebp - 0x388], ebx 
0055abd2  mov ebx, dword ptr [ebp - 0xd4] 
0055abd8  push ecx 
0055abd9  mov dword ptr [edx + 0xc], ebx 
0055abdc  push 0x5e01a0 
0055abe1  lea edx, [ebp - 0x80] 
0055abe4  push edx 
0055abe5  mov dword ptr [ebp - 0xd0], 2 
0055abef  call dword ptr [0x5ea4b0] __vbaVarAdd
0055abf5  push eax 
0055abf6  call dword ptr [0x5ea3e0] __vbaR4Var
0055abfc  mov eax, dword ptr [ebp - 0x388] 
0055ac02  push ecx 
0055ac03  fstp dword ptr [esp] 
0055ac06  push esi 
0055ac07  call dword ptr [eax + 0x2dc] 
0055ac0d  test eax, eax 
0055ac0f  jge 0x55ac23 
0055ac11  push 0x2dc 
0055ac16  push 0x40dafc 
0055ac1b  push esi 
0055ac1c  push eax 
0055ac1d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ac23  fld dword ptr [ebp - 0xf4] 
0055ac29  mov edi, dword ptr [0x5ea4c0] 
0055ac2f  call edi 
0055ac31  lea ecx, [ebp - 0x80] 
0055ac34  mov dword ptr [ebp - 0x24], eax 
0055ac37  call dword ptr [0x5ea2d8] __vbaFreeVar
0055ac3d  lea edx, [ebp - 0xf4] 
0055ac43  push edx 
0055ac44  sub esp, 0x10 
0055ac47  mov edx, esp 
0055ac49  mov eax, 3 
0055ac4e  mov dword ptr [edx], eax 
0055ac50  mov dword ptr [ebp - 0xc8], eax 
0055ac56  mov dword ptr [ebp - 0xd0], eax 
0055ac5c  mov eax, dword ptr [ebp - 0xdc] 
0055ac62  mov dword ptr [edx + 4], eax 
0055ac65  mov eax, 1 
0055ac6a  mov dword ptr [edx + 8], eax 
0055ac6d  mov eax, dword ptr [ebp - 0xd0] 
0055ac73  mov dword ptr [edx + 0xc], ebx 
0055ac76  sub esp, 0x10 
0055ac79  mov ecx, dword ptr [esi] 
0055ac7b  mov edx, esp 
0055ac7d  mov dword ptr [edx], eax 
0055ac7f  mov eax, dword ptr [ebp - 0xcc] 
0055ac85  mov dword ptr [edx + 4], eax 
0055ac88  mov eax, dword ptr [ebp - 0xc8] 
0055ac8e  mov dword ptr [edx + 8], eax 
0055ac91  mov eax, dword ptr [ebp - 0xc4] 
0055ac97  mov dword ptr [edx + 0xc], eax 
0055ac9a  mov edx, dword ptr [0x5e01b0] 
0055aca0  add edx, 0x27f 
0055aca6  jo 0x563e87 
0055acac  mov dword ptr [ebp - 0x38c], edx 
0055acb2  fild dword ptr [ebp - 0x38c] 
0055acb8  fstp dword ptr [ebp - 0x390] 
0055acbe  mov eax, dword ptr [ebp - 0x390] 
0055acc4  push eax 
0055acc5  push esi 
0055acc6  call dword ptr [ecx + 0x2e0] 
0055accc  test eax, eax 
0055acce  jge 0x55ace2 
0055acd0  push 0x2e0 
0055acd5  push 0x40dafc 
0055acda  push esi 
0055acdb  push eax 
0055acdc  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ace2  fld dword ptr [ebp - 0xf4] 
0055ace8  call edi 
0055acea  mov ecx, dword ptr [esi] 
0055acec  lea edx, [ebp - 0xf4] 
0055acf2  push edx 
0055acf3  sub esp, 0x10 
0055acf6  mov edx, esp 
0055acf8  mov dword ptr [ebp - 0x1c], eax 
0055acfb  mov eax, 3 
0055ad00  mov dword ptr [edx], eax 
0055ad02  mov dword ptr [ebp - 0xc8], eax 
0055ad08  mov dword ptr [ebp - 0xd0], eax 
0055ad0e  mov eax, dword ptr [ebp - 0xdc] 
0055ad14  mov dword ptr [edx + 4], eax 
0055ad17  mov eax, 1 
0055ad1c  mov dword ptr [edx + 8], eax 
0055ad1f  mov eax, dword ptr [ebp - 0xd0] 
0055ad25  mov dword ptr [edx + 0xc], ebx 
0055ad28  sub esp, 0x10 
0055ad2b  mov edx, esp 
0055ad2d  mov dword ptr [edx], eax 
0055ad2f  mov eax, dword ptr [ebp - 0xcc] 
0055ad35  mov dword ptr [edx + 4], eax 
0055ad38  mov eax, dword ptr [ebp - 0xc8] 
0055ad3e  mov dword ptr [edx + 8], eax 
0055ad41  mov eax, dword ptr [ebp - 0xc4] 
0055ad47  push 0x44800000 
0055ad4c  push esi 
0055ad4d  mov dword ptr [edx + 0xc], eax 
0055ad50  call dword ptr [ecx + 0x2dc] 
0055ad56  test eax, eax 
0055ad58  jge 0x55ad6c 
0055ad5a  push 0x2dc 
0055ad5f  push 0x40dafc 
0055ad64  push esi 
0055ad65  push eax 
0055ad66  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ad6c  fld dword ptr [ebp - 0xf4] 
0055ad72  call edi 
0055ad74  mov ecx, dword ptr [esi] 
0055ad76  lea edx, [ebp - 0xf4] 
0055ad7c  push edx 
0055ad7d  sub esp, 0x10 
0055ad80  mov edx, esp 
0055ad82  mov dword ptr [ebp - 0x38], eax 
0055ad85  mov eax, 3 
0055ad8a  mov dword ptr [edx], eax 
0055ad8c  mov dword ptr [ebp - 0xc8], eax 
0055ad92  mov dword ptr [ebp - 0xd0], eax 
0055ad98  mov eax, dword ptr [ebp - 0xdc] 
0055ad9e  mov dword ptr [edx + 4], eax 
0055ada1  mov dword ptr [ebp - 0xd8], 1 
0055adab  mov eax, dword ptr [ebp - 0xd8] 
0055adb1  mov dword ptr [edx + 8], eax 
0055adb4  mov eax, dword ptr [ebp - 0xd0] 
0055adba  mov dword ptr [edx + 0xc], ebx 
0055adbd  sub esp, 0x10 
0055adc0  mov edx, esp 
0055adc2  mov dword ptr [edx], eax 
0055adc4  mov eax, dword ptr [ebp - 0xcc] 
0055adca  mov dword ptr [edx + 4], eax 
0055adcd  mov eax, dword ptr [ebp - 0xc8] 
0055add3  mov dword ptr [edx + 8], eax 
0055add6  mov eax, dword ptr [ebp - 0xc4] 
0055addc  push 0x43010000 
0055ade1  push esi 
0055ade2  mov dword ptr [edx + 0xc], eax 
0055ade5  call dword ptr [ecx + 0x2e0] 
0055adeb  test eax, eax 
0055aded  jge 0x55b0ad 
0055adf3  push 0x2e0 
0055adf8  push 0x40dafc 
0055adfd  push esi 
0055adfe  push eax 
0055adff  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ae05  fld dword ptr [ebp - 0xf4] 
0055ae0b  call edi 
0055ae0d  mov dword ptr [ebp - 0x20], eax 
0055ae10  jmp 0x55b0c0 
0055ae15  cmp cx, 0x320 
0055ae1a  jne 0x55b0ba 
0055ae20  mov ebx, dword ptr [esi] 
0055ae22  mov dword ptr [ebp - 0xc8], eax 
0055ae28  lea eax, [ebp - 0xf4] 
0055ae2e  push eax 
0055ae2f  sub esp, 0x10 
0055ae32  mov eax, esp 
0055ae34  mov edx, 3 
0055ae39  mov dword ptr [eax], edx 
0055ae3b  mov edi, edx 
0055ae3d  mov edx, dword ptr [ebp - 0xec] 
0055ae43  mov dword ptr [eax + 4], edx 
0055ae46  mov ecx, 1 
0055ae4b  mov dword ptr [eax + 8], ecx 
0055ae4e  mov dword ptr [ebp - 0xe8], ecx 
0055ae54  mov ecx, dword ptr [ebp - 0xe4] 
0055ae5a  mov dword ptr [eax + 0xc], ecx 
0055ae5d  sub esp, 0x10 
0055ae60  mov edx, esp 
0055ae62  mov eax, edi 
0055ae64  mov dword ptr [edx], eax 
0055ae66  mov eax, dword ptr [ebp - 0xdc] 
0055ae6c  mov dword ptr [edx + 4], eax 
0055ae6f  mov dword ptr [edx + 8], edi 
0055ae72  lea ecx, [ebp - 0xd0] 
0055ae78  mov dword ptr [ebp - 0x394], ebx 
0055ae7e  mov ebx, dword ptr [ebp - 0xd4] 
0055ae84  push ecx 
0055ae85  mov dword ptr [edx + 0xc], ebx 
0055ae88  push 0x5e01a0 
0055ae8d  lea edx, [ebp - 0x80] 
0055ae90  push edx 
0055ae91  mov dword ptr [ebp - 0xd0], 2 
0055ae9b  call dword ptr [0x5ea4b0] __vbaVarAdd
0055aea1  push eax 
0055aea2  call dword ptr [0x5ea3e0] __vbaR4Var
0055aea8  mov eax, dword ptr [ebp - 0x394] 
0055aeae  push ecx 
0055aeaf  fstp dword ptr [esp] 
0055aeb2  push esi 
0055aeb3  call dword ptr [eax + 0x2dc] 
0055aeb9  test eax, eax 
0055aebb  jge 0x55aecf 
0055aebd  push 0x2dc 
0055aec2  push 0x40dafc 
0055aec7  push esi 
0055aec8  push eax 
0055aec9  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055aecf  fld dword ptr [ebp - 0xf4] 
0055aed5  mov edi, dword ptr [0x5ea4c0] 
0055aedb  call edi 
0055aedd  lea ecx, [ebp - 0x80] 
0055aee0  mov dword ptr [ebp - 0x24], eax 
0055aee3  call dword ptr [0x5ea2d8] __vbaFreeVar
0055aee9  lea edx, [ebp - 0xf4] 
0055aeef  push edx 
0055aef0  sub esp, 0x10 
0055aef3  mov edx, esp 
0055aef5  mov eax, 3 
0055aefa  mov dword ptr [edx], eax 
0055aefc  mov dword ptr [ebp - 0xc8], eax 
0055af02  mov dword ptr [ebp - 0xd0], eax 
0055af08  mov eax, dword ptr [ebp - 0xdc] 
0055af0e  mov dword ptr [edx + 4], eax 
0055af11  mov eax, 1 
0055af16  mov dword ptr [edx + 8], eax 
0055af19  mov eax, dword ptr [ebp - 0xd0] 
0055af1f  mov dword ptr [edx + 0xc], ebx 
0055af22  sub esp, 0x10 
0055af25  mov ecx, dword ptr [esi] 
0055af27  mov edx, esp 
0055af29  mov dword ptr [edx], eax 
0055af2b  mov eax, dword ptr [ebp - 0xcc] 
0055af31  mov dword ptr [edx + 4], eax 
0055af34  mov eax, dword ptr [ebp - 0xc8] 
0055af3a  mov dword ptr [edx + 8], eax 
0055af3d  mov eax, dword ptr [ebp - 0xc4] 
0055af43  mov dword ptr [edx + 0xc], eax 
0055af46  mov edx, dword ptr [0x5e01b0] 
0055af4c  add edx, 0x1f3 
0055af52  jo 0x563e87 
0055af58  mov dword ptr [ebp - 0x398], edx 
0055af5e  fild dword ptr [ebp - 0x398] 
0055af64  fstp dword ptr [ebp - 0x39c] 
0055af6a  mov eax, dword ptr [ebp - 0x39c] 
0055af70  push eax 
0055af71  push esi 
0055af72  call dword ptr [ecx + 0x2e0] 
0055af78  test eax, eax 
0055af7a  jge 0x55af8e 
0055af7c  push 0x2e0 
0055af81  push 0x40dafc 
0055af86  push esi 
0055af87  push eax 
0055af88  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055af8e  fld dword ptr [ebp - 0xf4] 
0055af94  call edi 
0055af96  mov ecx, dword ptr [esi] 
0055af98  lea edx, [ebp - 0xf4] 
0055af9e  push edx 
0055af9f  sub esp, 0x10 
0055afa2  mov edx, esp 
0055afa4  mov dword ptr [ebp - 0x1c], eax 
0055afa7  mov eax, 3 
0055afac  mov dword ptr [edx], eax 
0055afae  mov dword ptr [ebp - 0xc8], eax 
0055afb4  mov dword ptr [ebp - 0xd0], eax 
0055afba  mov eax, dword ptr [ebp - 0xdc] 
0055afc0  mov dword ptr [edx + 4], eax 
0055afc3  mov eax, 1 
0055afc8  mov dword ptr [edx + 8], eax 
0055afcb  mov eax, dword ptr [ebp - 0xd0] 
0055afd1  mov dword ptr [edx + 0xc], ebx 
0055afd4  sub esp, 0x10 
0055afd7  mov edx, esp 
0055afd9  mov dword ptr [edx], eax 
0055afdb  mov eax, dword ptr [ebp - 0xcc] 
0055afe1  mov dword ptr [edx + 4], eax 
0055afe4  mov eax, dword ptr [ebp - 0xc8] 
0055afea  mov dword ptr [edx + 8], eax 
0055afed  mov eax, dword ptr [ebp - 0xc4] 
0055aff3  push 0x44480000 
0055aff8  push esi 
0055aff9  mov dword ptr [edx + 0xc], eax 
0055affc  call dword ptr [ecx + 0x2dc] 
0055b002  test eax, eax 
0055b004  jge 0x55b018 
0055b006  push 0x2dc 
0055b00b  push 0x40dafc 
0055b010  push esi 
0055b011  push eax 
0055b012  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b018  fld dword ptr [ebp - 0xf4] 
0055b01e  call edi 
0055b020  mov ecx, dword ptr [esi] 
0055b022  lea edx, [ebp - 0xf4] 
0055b028  push edx 
0055b029  sub esp, 0x10 
0055b02c  mov edx, esp 
0055b02e  mov dword ptr [ebp - 0x38], eax 
0055b031  mov eax, 3 
0055b036  mov dword ptr [edx], eax 
0055b038  mov dword ptr [ebp - 0xc8], eax 
0055b03e  mov dword ptr [ebp - 0xd0], eax 
0055b044  mov eax, dword ptr [ebp - 0xdc] 
0055b04a  mov dword ptr [edx + 4], eax 
0055b04d  mov dword ptr [ebp - 0xd8], 1 
0055b057  mov eax, dword ptr [ebp - 0xd8] 
0055b05d  mov dword ptr [edx + 8], eax 
0055b060  mov eax, dword ptr [ebp - 0xd0] 
0055b066  mov dword ptr [edx + 0xc], ebx 
0055b069  sub esp, 0x10 
0055b06c  mov edx, esp 
0055b06e  mov dword ptr [edx], eax 
0055b070  mov eax, dword ptr [ebp - 0xcc] 
0055b076  mov dword ptr [edx + 4], eax 
0055b079  mov eax, dword ptr [ebp - 0xc8] 
0055b07f  mov dword ptr [edx + 8], eax 
0055b082  mov eax, dword ptr [ebp - 0xc4] 
0055b088  push 0x42ca0000 
0055b08d  push esi 
0055b08e  mov dword ptr [edx + 0xc], eax 
0055b091  call dword ptr [ecx + 0x2e0] 
0055b097  test eax, eax 
0055b099  jge 0x55b0ad 
0055b09b  push 0x2e0 
0055b0a0  push 0x40dafc 
0055b0a5  push esi 
0055b0a6  push eax 
0055b0a7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b0ad  fld dword ptr [ebp - 0xf4] 
0055b0b3  call edi 
0055b0b5  mov dword ptr [ebp - 0x20], eax 
0055b0b8  jmp 0x55b0c0 
0055b0ba  mov ebx, dword ptr [ebp - 0xd4] 
0055b0c0  push 0x40c8f8 
0055b0c5  push esi 
0055b0c6  call dword ptr [0x5ea4ec] __vbaCastObj
0055b0cc  mov edi, dword ptr [0x5ea358] 
0055b0d2  push eax 
0055b0d3  lea ecx, [ebp - 0x5c] 
0055b0d6  push ecx 
0055b0d7  call edi 
0055b0d9  lea edx, [ebp - 0x5c] 
0055b0dc  push edx 
0055b0dd  lea eax, [ebp - 0x80] 
0055b0e0  push eax 
0055b0e1  call 0x5acab0 
0055b0e6  lea ecx, [ebp - 0x5c] 
0055b0e9  call dword ptr [0x5ea514] __vbaFreeObj
0055b0ef  lea ecx, [ebp - 0x80] 
0055b0f2  call dword ptr [0x5ea2d8] __vbaFreeVar
0055b0f8  mov cx, word ptr [ebp - 0x20] 
0055b0fc  mov word ptr [ebp - 0xe8], cx 
0055b103  mov cx, word ptr [ebp - 0x1c] 
0055b107  mov dx, word ptr [ebp - 0x38] 
0055b10b  mov word ptr [ebp - 0xc8], cx 
0055b112  sub esp, 0x10 
0055b115  mov ecx, esp 
0055b117  mov eax, 2 
0055b11c  mov dword ptr [ecx], eax 
0055b11e  mov dword ptr [ebp - 0xd0], eax 
0055b124  mov eax, dword ptr [ebp - 0xec] 
0055b12a  mov dword ptr [ecx + 4], eax 
0055b12d  mov eax, dword ptr [ebp - 0xe8] 
0055b133  mov dword ptr [ecx + 8], eax 
0055b136  mov eax, dword ptr [ebp - 0xe4] 
0055b13c  mov dword ptr [ecx + 0xc], eax 
0055b13f  sub esp, 0x10 
0055b142  mov ecx, esp 
0055b144  mov eax, 2 
0055b149  mov dword ptr [ecx], eax 
0055b14b  mov eax, dword ptr [ebp - 0xdc] 
0055b151  mov dword ptr [ecx + 4], eax 
0055b154  mov word ptr [ebp - 0xd8], dx 
0055b15b  mov eax, dword ptr [ebp - 0xd8] 
0055b161  mov dword ptr [ecx + 8], eax 
0055b164  mov eax, dword ptr [ebp - 0xd0] 
0055b16a  mov dword ptr [ecx + 0xc], ebx 
0055b16d  sub esp, 0x10 
0055b170  mov edx, dword ptr [esi] 
0055b172  mov ecx, esp 
0055b174  mov dword ptr [ecx], eax 
0055b176  mov eax, dword ptr [ebp - 0xcc] 
0055b17c  mov dword ptr [ecx + 4], eax 
0055b17f  mov eax, dword ptr [ebp - 0xc8] 
0055b185  mov dword ptr [ecx + 8], eax 
0055b188  mov eax, dword ptr [ebp - 0xc4] 
0055b18e  mov dword ptr [ecx + 0xc], eax 
0055b191  movsx ecx, word ptr [ebp - 0x24] 
0055b195  mov dword ptr [ebp - 0x3a0], ecx 
0055b19b  fild dword ptr [ebp - 0x3a0] 
0055b1a1  fstp dword ptr [ebp - 0x3a4] 
0055b1a7  mov eax, dword ptr [ebp - 0x3a4] 
0055b1ad  push eax 
0055b1ae  push esi 
0055b1af  call dword ptr [edx + 0x2a4] 
0055b1b5  test eax, eax 
0055b1b7  jge 0x55b1cb 
0055b1b9  push 0x2a4 
0055b1be  push 0x40dafc 
0055b1c3  push esi 
0055b1c4  push eax 
0055b1c5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b1cb  mov ecx, dword ptr [esi] 
0055b1cd  push esi 
0055b1ce  call dword ptr [ecx + 0x304] 
0055b1d4  push eax 
0055b1d5  lea edx, [ebp - 0x64] 
0055b1d8  push edx 
0055b1d9  call edi 
0055b1db  mov dword ptr [ebp - 0x104], eax 
0055b1e1  mov eax, dword ptr [0x5e136c] 
0055b1e6  test eax, eax 
0055b1e8  jne 0x55b1fa 
0055b1ea  push 0x5e136c 
0055b1ef  push 0x40c8e8 
0055b1f4  call dword ptr [0x5ea460] __vbaNew2
0055b1fa  mov ebx, dword ptr [0x5e136c] 
0055b200  xor eax, eax 
0055b202  mov ax, word ptr [0x5e0088] 
0055b208  push 0x40e258 
0055b20d  mov dword ptr [ebp - 0xfc], ebx 
0055b213  push eax 
0055b214  call dword ptr [0x5ea2b8] __vbaStrI2
0055b21a  mov edx, eax 
0055b21c  lea ecx, [ebp - 0x4c] 
0055b21f  call dword ptr [0x5ea4e8] __vbaStrMove
0055b225  push eax 
0055b226  call dword ptr [0x5ea318] __vbaStrCat
0055b22c  lea ecx, [ebp - 0x5c] 
0055b22f  push ecx 
0055b230  lea edx, [ebp - 0x34] 
0055b233  mov dword ptr [ebp - 0x78], eax 
0055b236  mov dword ptr [ebp - 0x80], 8 
0055b23d  mov ebx, dword ptr [ebx] 
0055b23f  push edx 
0055b240  call dword ptr [0x5ea450] __vbaI2Var
0055b246  mov ecx, dword ptr [ebp - 0x80] 
0055b249  mov edx, dword ptr [ebp - 0x7c] 
0055b24c  mov dword ptr [ebp - 0x3a8], ebx 
0055b252  mov ebx, dword ptr [ebp - 0xfc] 
0055b258  push eax 
0055b259  sub esp, 0x10 
0055b25c  mov eax, esp 
0055b25e  mov dword ptr [eax], ecx 
0055b260  mov ecx, dword ptr [ebp - 0x78] 
0055b263  mov dword ptr [eax + 4], edx 
0055b266  mov edx, dword ptr [ebp - 0x74] 
0055b269  mov dword ptr [eax + 8], ecx 
0055b26c  mov dword ptr [eax + 0xc], edx 
0055b26f  mov eax, dword ptr [ebp - 0x3a8] 
0055b275  push ebx 
0055b276  call dword ptr [eax + 0x34] 
0055b279  test eax, eax 
0055b27b  jge 0x55b28c 
0055b27d  push 0x34 
0055b27f  push 0x40c8d8 
0055b284  push ebx 
0055b285  push eax 
0055b286  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b28c  mov eax, dword ptr [ebp - 0x5c] 
0055b28f  mov ecx, dword ptr [ebp - 0x104] 
0055b295  push eax 
0055b296  lea edx, [ebp - 0x60] 
0055b299  mov dword ptr [ebp - 0x5c], 0 
0055b2a0  mov ebx, dword ptr [ecx] 
0055b2a2  push edx 
0055b2a3  call edi 
0055b2a5  push eax 
0055b2a6  mov dword ptr [ebp - 0x3ac], ebx 
0055b2ac  mov ebx, dword ptr [ebp - 0x104] 
0055b2b2  mov eax, dword ptr [ebp - 0x3ac] 
0055b2b8  push ebx 
0055b2b9  call dword ptr [eax + 0x64] 
0055b2bc  test eax, eax 
0055b2be  jge 0x55b2cf 
0055b2c0  push 0x64 
0055b2c2  push 0x40d8e0 
0055b2c7  push ebx 
0055b2c8  push eax 
0055b2c9  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b2cf  lea ecx, [ebp - 0x4c] 
0055b2d2  call dword ptr [0x5ea510] __vbaFreeStr
0055b2d8  lea ecx, [ebp - 0x64] 
0055b2db  push ecx 
0055b2dc  lea edx, [ebp - 0x60] 
0055b2df  push edx 
0055b2e0  push 2 
0055b2e2  call dword ptr [0x5ea300] __vbaFreeObjList
0055b2e8  add esp, 0xc 
0055b2eb  lea ecx, [ebp - 0x80] 
0055b2ee  call dword ptr [0x5ea2d8] __vbaFreeVar
0055b2f4  mov eax, dword ptr [esi] 
0055b2f6  push esi 
0055b2f7  call dword ptr [eax + 0x368] 
0055b2fd  push eax 
0055b2fe  lea ecx, [ebp - 0x64] 
0055b301  push ecx 
0055b302  call edi 
0055b304  mov dword ptr [ebp - 0x104], eax 
0055b30a  mov eax, dword ptr [0x5e136c] 
0055b30f  test eax, eax 
0055b311  jne 0x55b323 
0055b313  push 0x5e136c 
0055b318  push 0x40c8e8 
0055b31d  call dword ptr [0x5ea460] __vbaNew2
0055b323  mov ebx, dword ptr [0x5e136c] 
0055b329  xor edx, edx 
0055b32b  mov dx, word ptr [0x5e0088] 
0055b332  push 0x40e27c 
0055b337  mov dword ptr [ebp - 0xfc], ebx 
0055b33d  push edx 
0055b33e  call dword ptr [0x5ea2b8] __vbaStrI2
0055b344  mov edx, eax 
0055b346  lea ecx, [ebp - 0x4c] 
0055b349  call dword ptr [0x5ea4e8] __vbaStrMove
0055b34f  push eax 
0055b350  call dword ptr [0x5ea318] __vbaStrCat
0055b356  mov dword ptr [ebp - 0x78], eax 
0055b359  lea eax, [ebp - 0x5c] 
0055b35c  push eax 
0055b35d  lea ecx, [ebp - 0x34] 
0055b360  mov dword ptr [ebp - 0x80], 8 
0055b367  mov ebx, dword ptr [ebx] 
0055b369  push ecx 
0055b36a  call dword ptr [0x5ea450] __vbaI2Var
0055b370  mov ecx, dword ptr [ebp - 0x7c] 
0055b373  mov dword ptr [ebp - 0x3b0], ebx 
0055b379  mov ebx, dword ptr [ebp - 0xfc] 
0055b37f  push eax 
0055b380  mov eax, dword ptr [ebp - 0x80] 
0055b383  sub esp, 0x10 
0055b386  mov edx, esp 
0055b388  mov dword ptr [edx], eax 
0055b38a  mov eax, dword ptr [ebp - 0x78] 
0055b38d  mov dword ptr [edx + 4], ecx 
0055b390  mov ecx, dword ptr [ebp - 0x74] 
0055b393  mov dword ptr [edx + 8], eax 
0055b396  mov dword ptr [edx + 0xc], ecx 
0055b399  mov edx, dword ptr [ebp - 0x3b0] 
0055b39f  push ebx 
0055b3a0  call dword ptr [edx + 0x34] 
0055b3a3  test eax, eax 
0055b3a5  jge 0x55b3b6 
0055b3a7  push 0x34 
0055b3a9  push 0x40c8d8 
0055b3ae  push ebx 
0055b3af  push eax 
0055b3b0  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b3b6  mov eax, dword ptr [ebp - 0x5c] 
0055b3b9  mov ecx, dword ptr [ebp - 0x104] 
0055b3bf  push eax 
0055b3c0  lea edx, [ebp - 0x60] 
0055b3c3  mov dword ptr [ebp - 0x5c], 0 
0055b3ca  mov ebx, dword ptr [ecx] 
0055b3cc  push edx 
0055b3cd  call edi 
0055b3cf  push eax 
0055b3d0  mov dword ptr [ebp - 0x3b4], ebx 
0055b3d6  mov ebx, dword ptr [ebp - 0x104] 
0055b3dc  mov eax, dword ptr [ebp - 0x3b4] 
0055b3e2  push ebx 
0055b3e3  call dword ptr [eax + 0x64] 
0055b3e6  test eax, eax 
0055b3e8  jge 0x55b3f9 
0055b3ea  push 0x64 
0055b3ec  push 0x40d8e0 
0055b3f1  push ebx 
0055b3f2  push eax 
0055b3f3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b3f9  lea ecx, [ebp - 0x4c] 
0055b3fc  call dword ptr [0x5ea510] __vbaFreeStr
0055b402  lea ecx, [ebp - 0x64] 
0055b405  push ecx 
0055b406  lea edx, [ebp - 0x60] 
0055b409  push edx 
0055b40a  push 2 
0055b40c  call dword ptr [0x5ea300] __vbaFreeObjList
0055b412  add esp, 0xc 
0055b415  lea ecx, [ebp - 0x80] 
0055b418  call dword ptr [0x5ea2d8] __vbaFreeVar
0055b41e  mov ecx, 0xc 
0055b423  call dword ptr [0x5ea3fc] __vbaUI1I2
0055b429  mov ecx, 1 
0055b42e  mov byte ptr [ebp - 0x118], al 
0055b434  lea ebx, [esi + 0x3c] 
0055b437  call dword ptr [0x5ea3fc] __vbaUI1I2
0055b43d  mov byte ptr [ebx], al 
0055b43f  mov al, byte ptr [ebp - 0x118] 
0055b445  cmp byte ptr [ebx], al 
0055b447  ja 0x55b670 
0055b44d  mov eax, dword ptr [0x5e136c] 
0055b452  test eax, eax 
0055b454  jne 0x55b466 
0055b456  push 0x5e136c 
0055b45b  push 0x40c8e8 
0055b460  call dword ptr [0x5ea460] __vbaNew2
0055b466  mov ecx, dword ptr [0x5e136c] 
0055b46c  xor edx, edx 
0055b46e  mov dx, word ptr [0x5e0088] 
0055b475  push 0x40c93c 
0055b47a  mov dword ptr [ebp - 0xfc], ecx 
0055b480  push edx 
0055b481  call dword ptr [0x5ea2b8] __vbaStrI2
0055b487  mov edx, eax 
0055b489  lea ecx, [ebp - 0x4c] 
0055b48c  call dword ptr [0x5ea4e8] __vbaStrMove
0055b492  push eax 
0055b493  call dword ptr [0x5ea318] __vbaStrCat
0055b499  mov edx, eax 
0055b49b  lea ecx, [ebp - 0x50] 
0055b49e  call dword ptr [0x5ea4e8] __vbaStrMove
0055b4a4  push eax 
0055b4a5  push 0x40e2ac 
0055b4aa  call dword ptr [0x5ea318] __vbaStrCat
0055b4b0  mov edx, eax 
0055b4b2  lea ecx, [ebp - 0x54] 
0055b4b5  call dword ptr [0x5ea4e8] __vbaStrMove
0055b4bb  push eax 
0055b4bc  xor eax, eax 
0055b4be  mov al, byte ptr [ebx] 
0055b4c0  push eax 
0055b4c1  call dword ptr [0x5ea410] __vbaStrUI1
0055b4c7  mov edx, eax 
0055b4c9  lea ecx, [ebp - 0x58] 
0055b4cc  call dword ptr [0x5ea4e8] __vbaStrMove
0055b4d2  push eax 
0055b4d3  call dword ptr [0x5ea318] __vbaStrCat
0055b4d9  mov ecx, dword ptr [ebp - 0xfc] 
0055b4df  mov dword ptr [ebp - 0x78], eax 
0055b4e2  lea edx, [ebp - 0x5c] 
0055b4e5  push edx 
0055b4e6  lea eax, [ebp - 0x34] 
0055b4e9  mov dword ptr [ebp - 0x80], 8 
0055b4f0  mov ebx, dword ptr [ecx] 
0055b4f2  push eax 
0055b4f3  call dword ptr [0x5ea450] __vbaI2Var
0055b4f9  mov edx, dword ptr [ebp - 0x80] 
0055b4fc  mov dword ptr [ebp - 0x3b8], ebx 
0055b502  mov ebx, dword ptr [ebp - 0xfc] 
0055b508  push eax 
0055b509  mov eax, dword ptr [ebp - 0x7c] 
0055b50c  sub esp, 0x10 
0055b50f  mov ecx, esp 
0055b511  mov dword ptr [ecx], edx 
0055b513  mov edx, dword ptr [ebp - 0x78] 
0055b516  mov dword ptr [ecx + 4], eax 
0055b519  mov eax, dword ptr [ebp - 0x74] 
0055b51c  mov dword ptr [ecx + 8], edx 
0055b51f  mov dword ptr [ecx + 0xc], eax 
0055b522  mov ecx, dword ptr [ebp - 0x3b8] 
0055b528  push ebx 
0055b529  call dword ptr [ecx + 0x34] 
0055b52c  test eax, eax 
0055b52e  jge 0x55b53f 
0055b530  push 0x34 
0055b532  push 0x40c8d8 
0055b537  push ebx 
0055b538  push eax 
0055b539  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b53f  mov edx, dword ptr [esi] 
0055b541  push 0x40c928 
0055b546  push 0 
0055b548  push 4 
0055b54a  push esi 
0055b54b  call dword ptr [edx + 0x3ac] 
0055b551  push eax 
0055b552  lea eax, [ebp - 0x60] 
0055b555  push eax 
0055b556  call edi 
0055b558  push eax 
0055b559  lea ecx, [ebp - 0x90] 
0055b55f  push ecx 
0055b560  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055b566  add esp, 0x10 
0055b569  push eax 
0055b56a  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055b570  push eax 
0055b571  lea edx, [ebp - 0x64] 
0055b574  push edx 
0055b575  call edi 
0055b577  mov ecx, dword ptr [ebp - 0x5c] 
0055b57a  lea edx, [ebp - 0x68] 
0055b57d  push edx 
0055b57e  lea edx, [ebp - 0xb0] 
0055b584  push edx 
0055b585  lea edx, [ebp - 0xa0] 
0055b58b  push edx 
0055b58c  lea edx, [ebp - 0xd0] 
0055b592  lea ebx, [esi + 0x3c] 
0055b595  push edx 
0055b596  mov dword ptr [ebp - 0x5c], 0 
0055b59d  mov dword ptr [ebp - 0xa8], ecx 
0055b5a3  mov dword ptr [ebp - 0xb0], 9 
0055b5ad  mov dword ptr [ebp - 0x98], 0x80020004 
0055b5b7  mov dword ptr [ebp - 0xa0], 0xa 
0055b5c1  mov dword ptr [ebp - 0xc8], ebx 
0055b5c7  mov dword ptr [ebp - 0xd0], 0x4011 
0055b5d1  mov ecx, dword ptr [eax] 
0055b5d3  push eax 
0055b5d4  mov dword ptr [ebp - 0x104], eax 
0055b5da  call dword ptr [ecx + 0x2c] 
0055b5dd  test eax, eax 
0055b5df  jge 0x55b5f6 
0055b5e1  mov ecx, dword ptr [ebp - 0x104] 
0055b5e7  push 0x2c 
0055b5e9  push 0x40c928 
0055b5ee  push ecx 
0055b5ef  push eax 
0055b5f0  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b5f6  mov eax, dword ptr [ebp - 0x68] 
0055b5f9  push eax 
0055b5fa  lea edx, [ebp - 0x48] 
0055b5fd  push edx 
0055b5fe  mov dword ptr [ebp - 0x68], 0 
0055b605  call dword ptr [0x5ea478] __vbaVarSetObj
0055b60b  lea eax, [ebp - 0x58] 
0055b60e  push eax 
0055b60f  lea ecx, [ebp - 0x54] 
0055b612  push ecx 
0055b613  lea edx, [ebp - 0x50] 
0055b616  push edx 
0055b617  lea eax, [ebp - 0x4c] 
0055b61a  push eax 
0055b61b  push 4 
0055b61d  call dword ptr [0x5ea484] __vbaFreeStrList
0055b623  add esp, 0x14 
0055b626  lea ecx, [ebp - 0x64] 
0055b629  push ecx 
0055b62a  lea edx, [ebp - 0x60] 
0055b62d  push edx 
0055b62e  push 2 
0055b630  call dword ptr [0x5ea300] __vbaFreeObjList
0055b636  add esp, 0xc 
0055b639  lea eax, [ebp - 0xb0] 
0055b63f  push eax 
0055b640  lea ecx, [ebp - 0xa0] 
0055b646  push ecx 
0055b647  lea edx, [ebp - 0x90] 
0055b64d  push edx 
0055b64e  lea eax, [ebp - 0x80] 
0055b651  push eax 
0055b652  push 4 
0055b654  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055b65a  mov cl, byte ptr [ebx] 
0055b65c  mov al, 1 
0055b65e  add esp, 0x14 
0055b661  add cl, al 
0055b663  jb 0x563e87 
0055b669  mov byte ptr [ebx], cl 
0055b66b  jmp 0x55b43f 
0055b670  mov edx, dword ptr [esi] 
0055b672  push esi 
0055b673  call dword ptr [edx + 0x334] 
0055b679  push eax 
0055b67a  lea eax, [ebp - 0x70] 
0055b67d  push eax 
0055b67e  call edi 
0055b680  mov ecx, dword ptr [esi] 
0055b682  push 0x40c928 
0055b687  push 0 
0055b689  push 4 
0055b68b  push esi 
0055b68c  mov dword ptr [ebp - 0x10c], eax 
0055b692  call dword ptr [ecx + 0x3ac] 
0055b698  push eax 
0055b699  lea edx, [ebp - 0x5c] 
0055b69c  push edx 
0055b69d  call edi 
0055b69f  push eax 
0055b6a0  lea eax, [ebp - 0x80] 
0055b6a3  push eax 
0055b6a4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055b6aa  add esp, 0x10 
0055b6ad  push eax 
0055b6ae  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055b6b4  push eax 
0055b6b5  lea ecx, [ebp - 0x60] 
0055b6b8  push ecx 
0055b6b9  call edi 
0055b6bb  mov ebx, eax 
0055b6bd  lea eax, [ebp - 0x64] 
0055b6c0  push eax 
0055b6c1  lea ecx, [ebp - 0x90] 
0055b6c7  push ecx 
0055b6c8  mov dword ptr [ebp - 0x88], 1 
0055b6d2  mov dword ptr [ebp - 0x90], 2 
0055b6dc  mov edx, dword ptr [ebx] 
0055b6de  push ebx 
0055b6df  call dword ptr [edx + 0x24] 
0055b6e2  test eax, eax 
0055b6e4  jge 0x55b6f5 
0055b6e6  push 0x24 
0055b6e8  push 0x40c928 
0055b6ed  push ebx 
0055b6ee  push eax 
0055b6ef  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b6f5  mov eax, dword ptr [ebp - 0x64] 
0055b6f8  mov edx, dword ptr [eax] 
0055b6fa  lea ecx, [ebp - 0x68] 
0055b6fd  push ecx 
0055b6fe  push eax 
0055b6ff  mov ebx, eax 
0055b701  call dword ptr [edx + 0x34] 
0055b704  test eax, eax 
0055b706  jge 0x55b717 
0055b708  push 0x34 
0055b70a  push 0x40c970 
0055b70f  push ebx 
0055b710  push eax 
0055b711  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b717  mov eax, dword ptr [ebp - 0x68] 
0055b71a  mov edx, dword ptr [ebp - 0x10c] 
0055b720  push eax 
0055b721  lea eax, [ebp - 0x6c] 
0055b724  mov dword ptr [ebp - 0x68], 0 
0055b72b  mov ebx, dword ptr [edx] 
0055b72d  push eax 
0055b72e  call edi 
0055b730  mov dword ptr [ebp - 0x3bc], ebx 
0055b736  mov ebx, dword ptr [ebp - 0x10c] 
0055b73c  mov ecx, dword ptr [ebp - 0x3bc] 
0055b742  push eax 
0055b743  push ebx 
0055b744  call dword ptr [ecx + 0x5c] 
0055b747  test eax, eax 
0055b749  jge 0x55b75a 
0055b74b  push 0x5c 
0055b74d  push 0x40c980 
0055b752  push ebx 
0055b753  push eax 
0055b754  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b75a  lea edx, [ebp - 0x70] 
0055b75d  push edx 
0055b75e  lea eax, [ebp - 0x6c] 
0055b761  push eax 
0055b762  lea ecx, [ebp - 0x64] 
0055b765  push ecx 
0055b766  lea edx, [ebp - 0x60] 
0055b769  push edx 
0055b76a  lea eax, [ebp - 0x5c] 
0055b76d  push eax 
0055b76e  push 5 
0055b770  call dword ptr [0x5ea300] __vbaFreeObjList
0055b776  add esp, 0x18 
0055b779  lea ecx, [ebp - 0x90] 
0055b77f  push ecx 
0055b780  lea edx, [ebp - 0x80] 
0055b783  push edx 
0055b784  push 2 
0055b786  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055b78c  mov eax, dword ptr [esi] 
0055b78e  add esp, 0xc 
0055b791  push esi 
0055b792  call dword ptr [eax + 0x380] 
0055b798  push eax 
0055b799  lea ecx, [ebp - 0x70] 
0055b79c  push ecx 
0055b79d  call edi 
0055b79f  mov edx, dword ptr [esi] 
0055b7a1  push 0x40c928 
0055b7a6  push 0 
0055b7a8  push 4 
0055b7aa  push esi 
0055b7ab  mov dword ptr [ebp - 0x10c], eax 
0055b7b1  call dword ptr [edx + 0x3ac] 
0055b7b7  push eax 
0055b7b8  lea eax, [ebp - 0x5c] 
0055b7bb  push eax 
0055b7bc  call edi 
0055b7be  push eax 
0055b7bf  lea ecx, [ebp - 0x80] 
0055b7c2  push ecx 
0055b7c3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055b7c9  add esp, 0x10 
0055b7cc  push eax 
0055b7cd  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055b7d3  push eax 
0055b7d4  lea edx, [ebp - 0x60] 
0055b7d7  push edx 
0055b7d8  call edi 
0055b7da  lea ecx, [ebp - 0x64] 
0055b7dd  push ecx 
0055b7de  lea edx, [ebp - 0x90] 
0055b7e4  mov ebx, eax 
0055b7e6  push edx 
0055b7e7  mov dword ptr [ebp - 0x88], 1 
0055b7f1  mov dword ptr [ebp - 0x90], 2 
0055b7fb  mov eax, dword ptr [ebx] 
0055b7fd  push ebx 
0055b7fe  call dword ptr [eax + 0x24] 
0055b801  test eax, eax 
0055b803  jge 0x55b814 
0055b805  push 0x24 
0055b807  push 0x40c928 
0055b80c  push ebx 
0055b80d  push eax 
0055b80e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b814  mov eax, dword ptr [ebp - 0x64] 
0055b817  mov ecx, dword ptr [eax] 
0055b819  lea edx, [ebp - 0x68] 
0055b81c  push edx 
0055b81d  push eax 
0055b81e  mov ebx, eax 
0055b820  call dword ptr [ecx + 0x34] 
0055b823  test eax, eax 
0055b825  jge 0x55b836 
0055b827  push 0x34 
0055b829  push 0x40c970 
0055b82e  push ebx 
0055b82f  push eax 
0055b830  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b836  mov eax, dword ptr [ebp - 0x68] 
0055b839  mov ecx, dword ptr [ebp - 0x10c] 
0055b83f  push eax 
0055b840  lea edx, [ebp - 0x6c] 
0055b843  mov dword ptr [ebp - 0x68], 0 
0055b84a  mov ebx, dword ptr [ecx] 
0055b84c  push edx 
0055b84d  call edi 
0055b84f  push eax 
0055b850  mov dword ptr [ebp - 0x3c0], ebx 
0055b856  mov ebx, dword ptr [ebp - 0x10c] 
0055b85c  mov eax, dword ptr [ebp - 0x3c0] 
0055b862  push ebx 
0055b863  call dword ptr [eax + 0x5c] 
0055b866  test eax, eax 
0055b868  jge 0x55b879 
0055b86a  push 0x5c 
0055b86c  push 0x40c980 
0055b871  push ebx 
0055b872  push eax 
0055b873  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b879  lea ecx, [ebp - 0x70] 
0055b87c  push ecx 
0055b87d  lea edx, [ebp - 0x6c] 
0055b880  push edx 
0055b881  lea eax, [ebp - 0x64] 
0055b884  push eax 
0055b885  lea ecx, [ebp - 0x60] 
0055b888  push ecx 
0055b889  lea edx, [ebp - 0x5c] 
0055b88c  push edx 
0055b88d  push 5 
0055b88f  call dword ptr [0x5ea300] __vbaFreeObjList
0055b895  add esp, 0x18 
0055b898  lea eax, [ebp - 0x90] 
0055b89e  push eax 
0055b89f  lea ecx, [ebp - 0x80] 
0055b8a2  push ecx 
0055b8a3  push 2 
0055b8a5  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055b8ab  mov ebx, dword ptr [0x5ea3fc] 
0055b8b1  add esp, 0xc 
0055b8b4  mov ecx, 4 
0055b8b9  call ebx 
0055b8bb  mov ecx, 1 
0055b8c0  mov byte ptr [ebp - 0x120], al 
0055b8c6  call ebx 
0055b8c8  mov byte ptr [esi + 0x3c], al 
0055b8cb  mov al, byte ptr [esi + 0x3c] 
0055b8ce  mov dl, byte ptr [ebp - 0x120] 
0055b8d4  cmp al, dl 
0055b8d6  mov eax, dword ptr [0x5e136c] 
0055b8db  ja 0x55baed 
0055b8e1  test eax, eax 
0055b8e3  jne 0x55b8f5 
0055b8e5  push 0x5e136c 
0055b8ea  push 0x40c8e8 
0055b8ef  call dword ptr [0x5ea460] __vbaNew2
0055b8f5  mov eax, dword ptr [0x5e136c] 
0055b8fa  xor ecx, ecx 
0055b8fc  mov cx, word ptr [0x5e0088] 
0055b903  push 0x40c93c 
0055b908  mov dword ptr [ebp - 0xfc], eax 
0055b90e  push ecx 
0055b90f  call dword ptr [0x5ea2b8] __vbaStrI2
0055b915  mov ebx, dword ptr [0x5ea4e8] 
0055b91b  mov edx, eax 
0055b91d  lea ecx, [ebp - 0x4c] 
0055b920  call ebx 
0055b922  push eax 
0055b923  call dword ptr [0x5ea318] __vbaStrCat
0055b929  mov edx, eax 
0055b92b  lea ecx, [ebp - 0x50] 
0055b92e  call ebx 
0055b930  push eax 
0055b931  push 0x40e2bc 
0055b936  call dword ptr [0x5ea318] __vbaStrCat
0055b93c  mov edx, eax 
0055b93e  lea ecx, [ebp - 0x54] 
0055b941  call ebx 
0055b943  xor edx, edx 
0055b945  mov dl, byte ptr [esi + 0x3c] 
0055b948  push eax 
0055b949  push edx 
0055b94a  call dword ptr [0x5ea410] __vbaStrUI1
0055b950  mov edx, eax 
0055b952  lea ecx, [ebp - 0x58] 
0055b955  call ebx 
0055b957  push eax 
0055b958  call dword ptr [0x5ea318] __vbaStrCat
0055b95e  lea ecx, [ebp - 0x5c] 
0055b961  mov dword ptr [ebp - 0x78], eax 
0055b964  mov eax, dword ptr [ebp - 0xfc] 
0055b96a  push ecx 
0055b96b  lea edx, [ebp - 0x34] 
0055b96e  mov dword ptr [ebp - 0x80], 8 
0055b975  mov ebx, dword ptr [eax] 
0055b977  push edx 
0055b978  call dword ptr [0x5ea450] __vbaI2Var
0055b97e  mov ecx, dword ptr [ebp - 0x80] 
0055b981  mov edx, dword ptr [ebp - 0x7c] 
0055b984  mov dword ptr [ebp - 0x3c4], ebx 
0055b98a  mov ebx, dword ptr [ebp - 0xfc] 
0055b990  push eax 
0055b991  sub esp, 0x10 
0055b994  mov eax, esp 
0055b996  mov dword ptr [eax], ecx 
0055b998  mov ecx, dword ptr [ebp - 0x78] 
0055b99b  mov dword ptr [eax + 4], edx 
0055b99e  mov edx, dword ptr [ebp - 0x74] 
0055b9a1  mov dword ptr [eax + 8], ecx 
0055b9a4  mov dword ptr [eax + 0xc], edx 
0055b9a7  mov eax, dword ptr [ebp - 0x3c4] 
0055b9ad  push ebx 
0055b9ae  call dword ptr [eax + 0x34] 
0055b9b1  test eax, eax 
0055b9b3  jge 0x55b9c4 
0055b9b5  push 0x34 
0055b9b7  push 0x40c8d8 
0055b9bc  push ebx 
0055b9bd  push eax 
0055b9be  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055b9c4  mov ecx, dword ptr [esi] 
0055b9c6  push 0x40c928 
0055b9cb  push 0 
0055b9cd  push 4 
0055b9cf  push esi 
0055b9d0  call dword ptr [ecx + 0x3c4] 
0055b9d6  push eax 
0055b9d7  lea edx, [ebp - 0x60] 
0055b9da  push edx 
0055b9db  call edi 
0055b9dd  push eax 
0055b9de  lea eax, [ebp - 0x90] 
0055b9e4  push eax 
0055b9e5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055b9eb  add esp, 0x10 
0055b9ee  push eax 
0055b9ef  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055b9f5  push eax 
0055b9f6  lea ecx, [ebp - 0x64] 
0055b9f9  push ecx 
0055b9fa  call edi 
0055b9fc  mov ebx, eax 
0055b9fe  mov eax, dword ptr [ebp - 0x5c] 
0055ba01  mov dword ptr [ebp - 0xa8], eax 
0055ba07  lea eax, [esi + 0x3c] 
0055ba0a  mov dword ptr [ebp - 0xc8], eax 
0055ba10  lea eax, [ebp - 0x68] 
0055ba13  push eax 
0055ba14  lea ecx, [ebp - 0xb0] 
0055ba1a  push ecx 
0055ba1b  lea eax, [ebp - 0xa0] 
0055ba21  push eax 
0055ba22  lea ecx, [ebp - 0xd0] 
0055ba28  push ecx 
0055ba29  mov dword ptr [ebp - 0x5c], 0 
0055ba30  mov dword ptr [ebp - 0xb0], 9 
0055ba3a  mov dword ptr [ebp - 0x98], 0x80020004 
0055ba44  mov dword ptr [ebp - 0xa0], 0xa 
0055ba4e  mov dword ptr [ebp - 0xd0], 0x4011 
0055ba58  mov edx, dword ptr [ebx] 
0055ba5a  push ebx 
0055ba5b  call dword ptr [edx + 0x2c] 
0055ba5e  test eax, eax 
0055ba60  jge 0x55ba71 
0055ba62  push 0x2c 
0055ba64  push 0x40c928 
0055ba69  push ebx 
0055ba6a  push eax 
0055ba6b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ba71  mov eax, dword ptr [ebp - 0x68] 
0055ba74  push eax 
0055ba75  lea edx, [ebp - 0x48] 
0055ba78  push edx 
0055ba79  mov dword ptr [ebp - 0x68], 0 
0055ba80  call dword ptr [0x5ea478] __vbaVarSetObj
0055ba86  lea eax, [ebp - 0x58] 
0055ba89  push eax 
0055ba8a  lea ecx, [ebp - 0x54] 
0055ba8d  push ecx 
0055ba8e  lea edx, [ebp - 0x50] 
0055ba91  push edx 
0055ba92  lea eax, [ebp - 0x4c] 
0055ba95  push eax 
0055ba96  push 4 
0055ba98  call dword ptr [0x5ea484] __vbaFreeStrList
0055ba9e  add esp, 0x14 
0055baa1  lea ecx, [ebp - 0x64] 
0055baa4  push ecx 
0055baa5  lea edx, [ebp - 0x60] 
0055baa8  push edx 
0055baa9  push 2 
0055baab  call dword ptr [0x5ea300] __vbaFreeObjList
0055bab1  add esp, 0xc 
0055bab4  lea eax, [ebp - 0xb0] 
0055baba  push eax 
0055babb  lea ecx, [ebp - 0xa0] 
0055bac1  push ecx 
0055bac2  lea edx, [ebp - 0x90] 
0055bac8  push edx 
0055bac9  lea eax, [ebp - 0x80] 
0055bacc  push eax 
0055bacd  push 4 
0055bacf  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055bad5  mov cl, byte ptr [esi + 0x3c] 
0055bad8  mov al, 1 
0055bada  add esp, 0x14 
0055badd  add cl, al 
0055badf  jb 0x563e87 
0055bae5  mov byte ptr [esi + 0x3c], cl 
0055bae8  jmp 0x55b8cb 
0055baed  test eax, eax 
0055baef  jne 0x55bb01 
0055baf1  push 0x5e136c 
0055baf6  push 0x40c8e8 
0055bafb  call dword ptr [0x5ea460] __vbaNew2
0055bb01  mov ebx, dword ptr [0x5e136c] 
0055bb07  xor edx, edx 
0055bb09  mov dx, word ptr [0x5e0088] 
0055bb10  push 0x40c93c 
0055bb15  mov dword ptr [ebp - 0xfc], ebx 
0055bb1b  push edx 
0055bb1c  call dword ptr [0x5ea2b8] __vbaStrI2
0055bb22  mov edx, eax 
0055bb24  lea ecx, [ebp - 0x4c] 
0055bb27  call dword ptr [0x5ea4e8] __vbaStrMove
0055bb2d  push eax 
0055bb2e  call dword ptr [0x5ea318] __vbaStrCat
0055bb34  mov edx, eax 
0055bb36  lea ecx, [ebp - 0x50] 
0055bb39  call dword ptr [0x5ea4e8] __vbaStrMove
0055bb3f  push eax 
0055bb40  push 0x40e2dc 
0055bb45  call dword ptr [0x5ea318] __vbaStrCat
0055bb4b  mov dword ptr [ebp - 0x78], eax 
0055bb4e  lea eax, [ebp - 0x5c] 
0055bb51  push eax 
0055bb52  lea ecx, [ebp - 0x34] 
0055bb55  mov dword ptr [ebp - 0x80], 8 
0055bb5c  mov ebx, dword ptr [ebx] 
0055bb5e  push ecx 
0055bb5f  call dword ptr [0x5ea450] __vbaI2Var
0055bb65  mov ecx, dword ptr [ebp - 0x7c] 
0055bb68  mov dword ptr [ebp - 0x3c8], ebx 
0055bb6e  mov ebx, dword ptr [ebp - 0xfc] 
0055bb74  push eax 
0055bb75  mov eax, dword ptr [ebp - 0x80] 
0055bb78  sub esp, 0x10 
0055bb7b  mov edx, esp 
0055bb7d  mov dword ptr [edx], eax 
0055bb7f  mov eax, dword ptr [ebp - 0x78] 
0055bb82  mov dword ptr [edx + 4], ecx 
0055bb85  mov ecx, dword ptr [ebp - 0x74] 
0055bb88  mov dword ptr [edx + 8], eax 
0055bb8b  mov dword ptr [edx + 0xc], ecx 
0055bb8e  mov edx, dword ptr [ebp - 0x3c8] 
0055bb94  push ebx 
0055bb95  call dword ptr [edx + 0x34] 
0055bb98  test eax, eax 
0055bb9a  jge 0x55bbab 
0055bb9c  push 0x34 
0055bb9e  push 0x40c8d8 
0055bba3  push ebx 
0055bba4  push eax 
0055bba5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055bbab  mov eax, dword ptr [esi] 
0055bbad  push 0x40c928 
0055bbb2  push 0 
0055bbb4  push 4 
0055bbb6  push esi 
0055bbb7  call dword ptr [eax + 0x3c4] 
0055bbbd  push eax 
0055bbbe  lea ecx, [ebp - 0x60] 
0055bbc1  push ecx 
0055bbc2  call edi 
0055bbc4  push eax 
0055bbc5  lea edx, [ebp - 0x90] 
0055bbcb  push edx 
0055bbcc  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055bbd2  add esp, 0x10 
0055bbd5  push eax 
0055bbd6  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055bbdc  push eax 
0055bbdd  lea eax, [ebp - 0x64] 
0055bbe0  push eax 
0055bbe1  call edi 
0055bbe3  mov ebx, eax 
0055bbe5  mov eax, dword ptr [ebp - 0x5c] 
0055bbe8  mov dword ptr [ebp - 0xb8], eax 
0055bbee  lea edx, [ebp - 0x68] 
0055bbf1  push edx 
0055bbf2  lea eax, [ebp - 0xc0] 
0055bbf8  push eax 
0055bbf9  lea edx, [ebp - 0xb0] 
0055bbff  push edx 
0055bc00  lea eax, [ebp - 0xa0] 
0055bc06  push eax 
0055bc07  mov dword ptr [ebp - 0x5c], 0 
0055bc0e  mov dword ptr [ebp - 0xc0], 9 
0055bc18  mov dword ptr [ebp - 0xa8], 0x80020004 
0055bc22  mov dword ptr [ebp - 0xb0], 0xa 
0055bc2c  mov dword ptr [ebp - 0x98], 5 
0055bc36  mov dword ptr [ebp - 0xa0], 2 
0055bc40  mov ecx, dword ptr [ebx] 
0055bc42  push ebx 
0055bc43  call dword ptr [ecx + 0x2c] 
0055bc46  test eax, eax 
0055bc48  jge 0x55bc59 
0055bc4a  push 0x2c 
0055bc4c  push 0x40c928 
0055bc51  push ebx 
0055bc52  push eax 
0055bc53  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055bc59  mov eax, dword ptr [ebp - 0x68] 
0055bc5c  push eax 
0055bc5d  lea ecx, [ebp - 0x48] 
0055bc60  push ecx 
0055bc61  mov dword ptr [ebp - 0x68], 0 
0055bc68  call dword ptr [0x5ea478] __vbaVarSetObj
0055bc6e  lea edx, [ebp - 0x50] 
0055bc71  push edx 
0055bc72  lea eax, [ebp - 0x4c] 
0055bc75  push eax 
0055bc76  push 2 
0055bc78  call dword ptr [0x5ea484] __vbaFreeStrList
0055bc7e  add esp, 0xc 
0055bc81  lea ecx, [ebp - 0x64] 
0055bc84  push ecx 
0055bc85  lea edx, [ebp - 0x60] 
0055bc88  push edx 
0055bc89  push 2 
0055bc8b  call dword ptr [0x5ea300] __vbaFreeObjList
0055bc91  add esp, 0xc 
0055bc94  lea eax, [ebp - 0xc0] 
0055bc9a  push eax 
0055bc9b  lea ecx, [ebp - 0xb0] 
0055bca1  push ecx 
0055bca2  lea edx, [ebp - 0xa0] 
0055bca8  push edx 
0055bca9  lea eax, [ebp - 0x90] 
0055bcaf  push eax 
0055bcb0  lea ecx, [ebp - 0x80] 
0055bcb3  push ecx 
0055bcb4  push 5 
0055bcb6  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055bcbc  mov eax, dword ptr [0x5e136c] 
0055bcc1  add esp, 0x18 
0055bcc4  test eax, eax 
0055bcc6  jne 0x55bcd8 
0055bcc8  push 0x5e136c 
0055bccd  push 0x40c8e8 
0055bcd2  call dword ptr [0x5ea460] __vbaNew2
0055bcd8  mov ebx, dword ptr [0x5e136c] 
0055bcde  xor edx, edx 
0055bce0  mov dx, word ptr [0x5e0088] 
0055bce7  push 0x40c93c 
0055bcec  mov dword ptr [ebp - 0xfc], ebx 
0055bcf2  push edx 
0055bcf3  call dword ptr [0x5ea2b8] __vbaStrI2
0055bcf9  mov edx, eax 
0055bcfb  lea ecx, [ebp - 0x4c] 
0055bcfe  call dword ptr [0x5ea4e8] __vbaStrMove
0055bd04  push eax 
0055bd05  call dword ptr [0x5ea318] __vbaStrCat
0055bd0b  mov edx, eax 
0055bd0d  lea ecx, [ebp - 0x50] 
0055bd10  call dword ptr [0x5ea4e8] __vbaStrMove
0055bd16  push eax 
0055bd17  push 0x40e300 
0055bd1c  call dword ptr [0x5ea318] __vbaStrCat
0055bd22  mov dword ptr [ebp - 0x78], eax 
0055bd25  lea eax, [ebp - 0x5c] 
0055bd28  push eax 
0055bd29  lea ecx, [ebp - 0x34] 
0055bd2c  mov dword ptr [ebp - 0x80], 8 
0055bd33  mov ebx, dword ptr [ebx] 
0055bd35  push ecx 
0055bd36  call dword ptr [0x5ea450] __vbaI2Var
0055bd3c  mov ecx, dword ptr [ebp - 0x7c] 
0055bd3f  mov dword ptr [ebp - 0x3cc], ebx 
0055bd45  mov ebx, dword ptr [ebp - 0xfc] 
0055bd4b  push eax 
0055bd4c  mov eax, dword ptr [ebp - 0x80] 
0055bd4f  sub esp, 0x10 
0055bd52  mov edx, esp 
0055bd54  mov dword ptr [edx], eax 
0055bd56  mov eax, dword ptr [ebp - 0x78] 
0055bd59  mov dword ptr [edx + 4], ecx 
0055bd5c  mov ecx, dword ptr [ebp - 0x74] 
0055bd5f  mov dword ptr [edx + 8], eax 
0055bd62  mov dword ptr [edx + 0xc], ecx 
0055bd65  mov edx, dword ptr [ebp - 0x3cc] 
0055bd6b  push ebx 
0055bd6c  call dword ptr [edx + 0x34] 
0055bd6f  test eax, eax 
0055bd71  jge 0x55bd82 
0055bd73  push 0x34 
0055bd75  push 0x40c8d8 
0055bd7a  push ebx 
0055bd7b  push eax 
0055bd7c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055bd82  mov eax, dword ptr [esi] 
0055bd84  push 0x40c928 
0055bd89  push 0 
0055bd8b  push 4 
0055bd8d  push esi 
0055bd8e  call dword ptr [eax + 0x3c4] 
0055bd94  push eax 
0055bd95  lea ecx, [ebp - 0x60] 
0055bd98  push ecx 
0055bd99  call edi 
0055bd9b  push eax 
0055bd9c  lea edx, [ebp - 0x90] 
0055bda2  push edx 
0055bda3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055bda9  add esp, 0x10 
0055bdac  push eax 
0055bdad  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055bdb3  push eax 
0055bdb4  lea eax, [ebp - 0x64] 
0055bdb7  push eax 
0055bdb8  call edi 
0055bdba  mov ebx, eax 
0055bdbc  mov eax, dword ptr [ebp - 0x5c] 
0055bdbf  mov dword ptr [ebp - 0xb8], eax 
0055bdc5  lea edx, [ebp - 0x68] 
0055bdc8  push edx 
0055bdc9  lea eax, [ebp - 0xc0] 
0055bdcf  push eax 
0055bdd0  lea edx, [ebp - 0xb0] 
0055bdd6  push edx 
0055bdd7  lea eax, [ebp - 0xa0] 
0055bddd  push eax 
0055bdde  mov dword ptr [ebp - 0x5c], 0 
0055bde5  mov dword ptr [ebp - 0xc0], 9 
0055bdef  mov dword ptr [ebp - 0xa8], 0x80020004 
0055bdf9  mov dword ptr [ebp - 0xb0], 0xa 
0055be03  mov dword ptr [ebp - 0x98], 6 
0055be0d  mov dword ptr [ebp - 0xa0], 2 
0055be17  mov ecx, dword ptr [ebx] 
0055be19  push ebx 
0055be1a  call dword ptr [ecx + 0x2c] 
0055be1d  test eax, eax 
0055be1f  jge 0x55be30 
0055be21  push 0x2c 
0055be23  push 0x40c928 
0055be28  push ebx 
0055be29  push eax 
0055be2a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055be30  mov eax, dword ptr [ebp - 0x68] 
0055be33  push eax 
0055be34  lea ecx, [ebp - 0x48] 
0055be37  push ecx 
0055be38  mov dword ptr [ebp - 0x68], 0 
0055be3f  call dword ptr [0x5ea478] __vbaVarSetObj
0055be45  lea edx, [ebp - 0x50] 
0055be48  push edx 
0055be49  lea eax, [ebp - 0x4c] 
0055be4c  push eax 
0055be4d  push 2 
0055be4f  call dword ptr [0x5ea484] __vbaFreeStrList
0055be55  add esp, 0xc 
0055be58  lea ecx, [ebp - 0x64] 
0055be5b  push ecx 
0055be5c  lea edx, [ebp - 0x60] 
0055be5f  push edx 
0055be60  push 2 
0055be62  call dword ptr [0x5ea300] __vbaFreeObjList
0055be68  add esp, 0xc 
0055be6b  lea eax, [ebp - 0xc0] 
0055be71  push eax 
0055be72  lea ecx, [ebp - 0xb0] 
0055be78  push ecx 
0055be79  lea edx, [ebp - 0xa0] 
0055be7f  push edx 
0055be80  lea eax, [ebp - 0x90] 
0055be86  push eax 
0055be87  lea ecx, [ebp - 0x80] 
0055be8a  push ecx 
0055be8b  push 5 
0055be8d  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055be93  mov eax, dword ptr [0x5e136c] 
0055be98  add esp, 0x18 
0055be9b  test eax, eax 
0055be9d  jne 0x55beaf 
0055be9f  push 0x5e136c 
0055bea4  push 0x40c8e8 
0055bea9  call dword ptr [0x5ea460] __vbaNew2
0055beaf  mov ebx, dword ptr [0x5e136c] 
0055beb5  xor edx, edx 
0055beb7  mov dx, word ptr [0x5e0088] 
0055bebe  push 0x40c93c 
0055bec3  mov dword ptr [ebp - 0xfc], ebx 
0055bec9  push edx 
0055beca  call dword ptr [0x5ea2b8] __vbaStrI2
0055bed0  mov edx, eax 
0055bed2  lea ecx, [ebp - 0x4c] 
0055bed5  call dword ptr [0x5ea4e8] __vbaStrMove
0055bedb  push eax 
0055bedc  call dword ptr [0x5ea318] __vbaStrCat
0055bee2  mov edx, eax 
0055bee4  lea ecx, [ebp - 0x50] 
0055bee7  call dword ptr [0x5ea4e8] __vbaStrMove
0055beed  push eax 
0055beee  push 0x40e320 
0055bef3  call dword ptr [0x5ea318] __vbaStrCat
0055bef9  mov dword ptr [ebp - 0x78], eax 
0055befc  lea eax, [ebp - 0x5c] 
0055beff  push eax 
0055bf00  lea ecx, [ebp - 0x34] 
0055bf03  mov dword ptr [ebp - 0x80], 8 
0055bf0a  mov ebx, dword ptr [ebx] 
0055bf0c  push ecx 
0055bf0d  call dword ptr [0x5ea450] __vbaI2Var
0055bf13  mov ecx, dword ptr [ebp - 0x7c] 
0055bf16  mov dword ptr [ebp - 0x3d0], ebx 
0055bf1c  mov ebx, dword ptr [ebp - 0xfc] 
0055bf22  push eax 
0055bf23  mov eax, dword ptr [ebp - 0x80] 
0055bf26  sub esp, 0x10 
0055bf29  mov edx, esp 
0055bf2b  mov dword ptr [edx], eax 
0055bf2d  mov eax, dword ptr [ebp - 0x78] 
0055bf30  mov dword ptr [edx + 4], ecx 
0055bf33  mov ecx, dword ptr [ebp - 0x74] 
0055bf36  mov dword ptr [edx + 8], eax 
0055bf39  mov dword ptr [edx + 0xc], ecx 
0055bf3c  mov edx, dword ptr [ebp - 0x3d0] 
0055bf42  push ebx 
0055bf43  call dword ptr [edx + 0x34] 
0055bf46  test eax, eax 
0055bf48  jge 0x55bf59 
0055bf4a  push 0x34 
0055bf4c  push 0x40c8d8 
0055bf51  push ebx 
0055bf52  push eax 
0055bf53  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055bf59  mov eax, dword ptr [esi] 
0055bf5b  push 0x40c928 
0055bf60  push 0 
0055bf62  push 4 
0055bf64  push esi 
0055bf65  call dword ptr [eax + 0x3c4] 
0055bf6b  push eax 
0055bf6c  lea ecx, [ebp - 0x60] 
0055bf6f  push ecx 
0055bf70  call edi 
0055bf72  push eax 
0055bf73  lea edx, [ebp - 0x90] 
0055bf79  push edx 
0055bf7a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055bf80  add esp, 0x10 
0055bf83  push eax 
0055bf84  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055bf8a  push eax 
0055bf8b  lea eax, [ebp - 0x64] 
0055bf8e  push eax 
0055bf8f  call edi 
0055bf91  mov ebx, eax 
0055bf93  mov eax, dword ptr [ebp - 0x5c] 
0055bf96  mov dword ptr [ebp - 0xb8], eax 
0055bf9c  lea edx, [ebp - 0x68] 
0055bf9f  push edx 
0055bfa0  lea eax, [ebp - 0xc0] 
0055bfa6  push eax 
0055bfa7  lea edx, [ebp - 0xb0] 
0055bfad  push edx 
0055bfae  lea eax, [ebp - 0xa0] 
0055bfb4  push eax 
0055bfb5  mov dword ptr [ebp - 0x5c], 0 
0055bfbc  mov dword ptr [ebp - 0xc0], 9 
0055bfc6  mov dword ptr [ebp - 0xa8], 0x80020004 
0055bfd0  mov dword ptr [ebp - 0xb0], 0xa 
0055bfda  mov dword ptr [ebp - 0x98], 7 
0055bfe4  mov dword ptr [ebp - 0xa0], 2 
0055bfee  mov ecx, dword ptr [ebx] 
0055bff0  push ebx 
0055bff1  call dword ptr [ecx + 0x2c] 
0055bff4  test eax, eax 
0055bff6  jge 0x55c007 
0055bff8  push 0x2c 
0055bffa  push 0x40c928 
0055bfff  push ebx 
0055c000  push eax 
0055c001  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055c007  mov eax, dword ptr [ebp - 0x68] 
0055c00a  push eax 
0055c00b  lea ecx, [ebp - 0x48] 
0055c00e  push ecx 
0055c00f  mov dword ptr [ebp - 0x68], 0 
0055c016  call dword ptr [0x5ea478] __vbaVarSetObj
0055c01c  lea edx, [ebp - 0x50] 
0055c01f  push edx 
0055c020  lea eax, [ebp - 0x4c] 
0055c023  push eax 
0055c024  push 2 
0055c026  call dword ptr [0x5ea484] __vbaFreeStrList
0055c02c  add esp, 0xc 
0055c02f  lea ecx, [ebp - 0x64] 
0055c032  push ecx 
0055c033  lea edx, [ebp - 0x60] 
0055c036  push edx 
0055c037  push 2 
0055c039  call dword ptr [0x5ea300] __vbaFreeObjList
0055c03f  add esp, 0xc 
0055c042  lea eax, [ebp - 0xc0] 
0055c048  push eax 
0055c049  lea ecx, [ebp - 0xb0] 
0055c04f  push ecx 
0055c050  lea edx, [ebp - 0xa0] 
0055c056  push edx 
0055c057  lea eax, [ebp - 0x90] 
0055c05d  push eax 
0055c05e  lea ecx, [ebp - 0x80] 
0055c061  push ecx 
0055c062  push 5 
0055c064  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055c06a  mov eax, dword ptr [0x5e136c] 
0055c06f  add esp, 0x18 
0055c072  test eax, eax 
0055c074  jne 0x55c086 
0055c076  push 0x5e136c 
0055c07b  push 0x40c8e8 
0055c080  call dword ptr [0x5ea460] __vbaNew2
0055c086  mov ebx, dword ptr [0x5e136c] 
0055c08c  xor edx, edx 
0055c08e  mov dx, word ptr [0x5e0088] 
0055c095  push 0x40c93c 
0055c09a  mov dword ptr [ebp - 0xfc], ebx 
0055c0a0  push edx 
0055c0a1  call dword ptr [0x5ea2b8] __vbaStrI2
0055c0a7  mov edx, eax 
0055c0a9  lea ecx, [ebp - 0x4c] 
0055c0ac  call dword ptr [0x5ea4e8] __vbaStrMove
0055c0b2  push eax 
0055c0b3  call dword ptr [0x5ea318] __vbaStrCat
0055c0b9  mov edx, eax 
0055c0bb  lea ecx, [ebp - 0x50] 
0055c0be  call dword ptr [0x5ea4e8] __vbaStrMove
0055c0c4  push eax 
0055c0c5  push 0x40e340 
0055c0ca  call dword ptr [0x5ea318] __vbaStrCat
0055c0d0  mov dword ptr [ebp - 0x78], eax 
0055c0d3  lea eax, [ebp - 0x5c] 
0055c0d6  push eax 
0055c0d7  lea ecx, [ebp - 0x34] 
0055c0da  mov dword ptr [ebp - 0x80], 8 
0055c0e1  mov ebx, dword ptr [ebx] 
0055c0e3  push ecx 
0055c0e4  call dword ptr [0x5ea450] __vbaI2Var
0055c0ea  mov ecx, dword ptr [ebp - 0x7c] 
0055c0ed  mov dword ptr [ebp - 0x3d4], ebx 
0055c0f3  mov ebx, dword ptr [ebp - 0xfc] 
0055c0f9  push eax 
0055c0fa  mov eax, dword ptr [ebp - 0x80] 
0055c0fd  sub esp, 0x10 
0055c100  mov edx, esp 
0055c102  mov dword ptr [edx], eax 
0055c104  mov eax, dword ptr [ebp - 0x78] 
0055c107  mov dword ptr [edx + 4], ecx 
0055c10a  mov ecx, dword ptr [ebp - 0x74] 
0055c10d  mov dword ptr [edx + 8], eax 
0055c110  mov dword ptr [edx + 0xc], ecx 
0055c113  mov edx, dword ptr [ebp - 0x3d4] 
0055c119  push ebx 
0055c11a  call dword ptr [edx + 0x34] 
0055c11d  test eax, eax 
0055c11f  jge 0x55c130 
0055c121  push 0x34 
0055c123  push 0x40c8d8 
0055c128  push ebx 
0055c129  push eax 
0055c12a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055c130  mov eax, dword ptr [esi] 
0055c132  push 0x40c928 
0055c137  push 0 
0055c139  push 4 
0055c13b  push esi 
0055c13c  call dword ptr [eax + 0x3c4] 
0055c142  push eax 
0055c143  lea ecx, [ebp - 0x60] 
0055c146  push ecx 
0055c147  call edi 
0055c149  push eax 
0055c14a  lea edx, [ebp - 0x90] 
0055c150  push edx 
0055c151  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055c157  add esp, 0x10 
0055c15a  push eax 
0055c15b  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055c161  push eax 
0055c162  lea eax, [ebp - 0x64] 
0055c165  push eax 
0055c166  call edi 
0055c168  mov ebx, eax 
0055c16a  mov eax, dword ptr [ebp - 0x5c] 
0055c16d  mov dword ptr [ebp - 0xb8], eax 
0055c173  lea edx, [ebp - 0x68] 
0055c176  push edx 
0055c177  lea eax, [ebp - 0xc0] 
0055c17d  push eax 
0055c17e  lea edx, [ebp - 0xb0] 
0055c184  push edx 
0055c185  lea eax, [ebp - 0xa0] 
0055c18b  push eax 
0055c18c  mov dword ptr [ebp - 0x5c], 0 
0055c193  mov dword ptr [ebp - 0xc0], 9 
0055c19d  mov dword ptr [ebp - 0xa8], 0x80020004 
0055c1a7  mov dword ptr [ebp - 0xb0], 0xa 
0055c1b1  mov dword ptr [ebp - 0x98], 8 
0055c1bb  mov dword ptr [ebp - 0xa0], 2 
0055c1c5  mov ecx, dword ptr [ebx] 
0055c1c7  push ebx 
0055c1c8  call dword ptr [ecx + 0x2c] 
0055c1cb  test eax, eax 
0055c1cd  jge 0x55c1de 
0055c1cf  push 0x2c 
0055c1d1  push 0x40c928 
0055c1d6  push ebx 
0055c1d7  push eax 
0055c1d8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055c1de  mov eax, dword ptr [ebp - 0x68] 
0055c1e1  push eax 
0055c1e2  lea ecx, [ebp - 0x48] 
0055c1e5  push ecx 
0055c1e6  mov dword ptr [ebp - 0x68], 0 
0055c1ed  call dword ptr [0x5ea478] __vbaVarSetObj
0055c1f3  lea edx, [ebp - 0x50] 
0055c1f6  push edx 
0055c1f7  lea eax, [ebp - 0x4c] 
0055c1fa  push eax 
0055c1fb  push 2 
0055c1fd  call dword ptr [0x5ea484] __vbaFreeStrList
0055c203  add esp, 0xc 
0055c206  lea ecx, [ebp - 0x64] 
0055c209  push ecx 
0055c20a  lea edx, [ebp - 0x60] 
0055c20d  push edx 
0055c20e  push 2 
0055c210  call dword ptr [0x5ea300] __vbaFreeObjList
0055c216  add esp, 0xc 
0055c219  lea eax, [ebp - 0xc0] 
0055c21f  push eax 
0055c220  lea ecx, [ebp - 0xb0] 
0055c226  push ecx 
0055c227  lea edx, [ebp - 0xa0] 
0055c22d  push edx 
0055c22e  lea eax, [ebp - 0x90] 
0055c234  push eax 
0055c235  lea ecx, [ebp - 0x80] 
0055c238  push ecx 
0055c239  push 5 
0055c23b  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055c241  mov eax, dword ptr [0x5e136c] 
0055c246  add esp, 0x18 
0055c249  test eax, eax 
0055c24b  jne 0x55c25d 
0055c24d  push 0x5e136c 
0055c252  push 0x40c8e8 
0055c257  call dword ptr [0x5ea460] __vbaNew2
0055c25d  mov ebx, dword ptr [0x5e136c] 
0055c263  xor edx, edx 
0055c265  mov dx, word ptr [0x5e0088] 
0055c26c  push 0x40c93c 
0055c271  mov dword ptr [ebp - 0xfc], ebx 
0055c277  push edx 
0055c278  call dword ptr [0x5ea2b8] __vbaStrI2
0055c27e  mov edx, eax 
0055c280  lea ecx, [ebp - 0x4c] 
0055c283  call dword ptr [0x5ea4e8] __vbaStrMove
0055c289  push eax 
0055c28a  call dword ptr [0x5ea318] __vbaStrCat
0055c290  mov edx, eax 
0055c292  lea ecx, [ebp - 0x50] 
0055c295  call dword ptr [0x5ea4e8] __vbaStrMove
0055c29b  push eax 
0055c29c  push 0x40e360 
0055c2a1  call dword ptr [0x5ea318] __vbaStrCat
0055c2a7  mov dword ptr [ebp - 0x78], eax 
0055c2aa  lea eax, [ebp - 0x5c] 
0055c2ad  push eax 
0055c2ae  lea ecx, [ebp - 0x34] 
0055c2b1  mov dword ptr [ebp - 0x80], 8 
0055c2b8  mov ebx, dword ptr [ebx] 
0055c2ba  push ecx 
0055c2bb  call dword ptr [0x5ea450] __vbaI2Var
0055c2c1  mov ecx, dword ptr [ebp - 0x7c] 
0055c2c4  mov dword ptr [ebp - 0x3d8], ebx 
0055c2ca  mov ebx, dword ptr [ebp - 0xfc] 
0055c2d0  push eax 
0055c2d1  mov eax, dword ptr [ebp - 0x80] 
0055c2d4  sub esp, 0x10 
0055c2d7  mov edx, esp 
0055c2d9  mov dword ptr [edx], eax 
0055c2db  mov eax, dword ptr [ebp - 0x78] 
0055c2de  mov dword ptr [edx + 4], ecx 
0055c2e1  mov ecx, dword ptr [ebp - 0x74] 
0055c2e4  mov dword ptr [edx + 8], eax 
0055c2e7  mov dword ptr [edx + 0xc], ecx 
0055c2ea  mov edx, dword ptr [ebp - 0x3d8] 
0055c2f0  push ebx 
0055c2f1  call dword ptr [edx + 0x34] 
0055c2f4  test eax, eax 
0055c2f6  jge 0x55c307 
0055c2f8  push 0x34 
0055c2fa  push 0x40c8d8 
0055c2ff  push ebx 
0055c300  push eax 
0055c301  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055c307  mov eax, dword ptr [esi] 
0055c309  push 0x40c928 
0055c30e  push 0 
0055c310  push 4 
0055c312  push esi 
0055c313  call dword ptr [eax + 0x3c4] 
0055c319  push eax 
0055c31a  lea ecx, [ebp - 0x60] 
0055c31d  push ecx 
0055c31e  call edi 
0055c320  push eax 
0055c321  lea edx, [ebp - 0x90] 
0055c327  push edx 
0055c328  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055c32e  add esp, 0x10 
0055c331  push eax 
0055c332  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055c338  push eax 
0055c339  lea eax, [ebp - 0x64] 
0055c33c  push eax 
0055c33d  call edi 
0055c33f  mov ebx, eax 
0055c341  mov eax, dword ptr [ebp - 0x5c] 
0055c344  mov dword ptr [ebp - 0xb8], eax 
0055c34a  mov eax, 9 
0055c34f  mov dword ptr [ebp - 0xc0], eax 
0055c355  mov dword ptr [ebp - 0x98], eax 
0055c35b  lea edx, [ebp - 0x68] 
0055c35e  push edx 
0055c35f  lea eax, [ebp - 0xc0] 
0055c365  push eax 
0055c366  lea edx, [ebp - 0xb0] 
0055c36c  push edx 
0055c36d  lea eax, [ebp - 0xa0] 
0055c373  push eax 
0055c374  mov dword ptr [ebp - 0x5c], 0 
0055c37b  mov dword ptr [ebp - 0xa8], 0x80020004 
0055c385  mov dword ptr [ebp - 0xb0], 0xa 
0055c38f  mov dword ptr [ebp - 0xa0], 2 
0055c399  mov ecx, dword ptr [ebx] 
0055c39b  push ebx 
0055c39c  call dword ptr [ecx + 0x2c] 
0055c39f  test eax, eax 
0055c3a1  jge 0x55c3b2 
0055c3a3  push 0x2c 
0055c3a5  push 0x40c928 
0055c3aa  push ebx 
0055c3ab  push eax 
0055c3ac  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055c3b2  mov eax, dword ptr [ebp - 0x68] 
0055c3b5  push eax 
0055c3b6  lea ecx, [ebp - 0x48] 
0055c3b9  push ecx 
0055c3ba  mov dword ptr [ebp - 0x68], 0 
0055c3c1  call dword ptr [0x5ea478] __vbaVarSetObj
0055c3c7  lea edx, [ebp - 0x50] 
0055c3ca  push edx 
0055c3cb  lea eax, [ebp - 0x4c] 
0055c3ce  push eax 
0055c3cf  push 2 
0055c3d1  call dword ptr [0x5ea484] __vbaFreeStrList
0055c3d7  add esp, 0xc 
0055c3da  lea ecx, [ebp - 0x64] 
0055c3dd  push ecx 
0055c3de  lea edx, [ebp - 0x60] 
0055c3e1  push edx 
0055c3e2  push 2 
0055c3e4  call dword ptr [0x5ea300] __vbaFreeObjList
0055c3ea  add esp, 0xc 
0055c3ed  lea eax, [ebp - 0xc0] 
0055c3f3  push eax 
0055c3f4  lea ecx, [ebp - 0xb0] 
0055c3fa  push ecx 
0055c3fb  lea edx, [ebp - 0xa0] 
0055c401  push edx 
0055c402  lea eax, [ebp - 0x90] 
0055c408  push eax 
0055c409  lea ecx, [ebp - 0x80] 
0055c40c  push ecx 
0055c40d  push 5 
0055c40f  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055c415  mov eax, dword ptr [0x5e136c] 
0055c41a  add esp, 0x18 
0055c41d  test eax, eax 
0055c41f  jne 0x55c431 
0055c421  push 0x5e136c 
0055c426  push 0x40c8e8 
0055c42b  call dword ptr [0x5ea460] __vbaNew2
0055c431  mov ebx, dword ptr [0x5e136c] 
0055c437  xor edx, edx 
0055c439  mov dx, word ptr [0x5e0088] 
0055c440  push 0x40c93c 
0055c445  mov dword ptr [ebp - 0xfc], ebx 
0055c44b  push edx 
0055c44c  call dword ptr [0x5ea2b8] __vbaStrI2
0055c452  mov edx, eax 
0055c454  lea ecx, [ebp - 0x4c] 
0055c457  call dword ptr [0x5ea4e8] __vbaStrMove
0055c45d  push eax 
0055c45e  call dword ptr [0x5ea318] __vbaStrCat
0055c464  mov edx, eax 
0055c466  lea ecx, [ebp - 0x50] 
0055c469  call dword ptr [0x5ea4e8] __vbaStrMove
0055c46f  push eax 
0055c470  push 0x40e398 
0055c475  call dword ptr [0x5ea318] __vbaStrCat
0055c47b  mov dword ptr [ebp - 0x78], eax 
0055c47e  lea eax, [ebp - 0x5c] 
0055c481  push eax 
0055c482  lea ecx, [ebp - 0x34] 
0055c485  mov dword ptr [ebp - 0x80], 8 
0055c48c  mov ebx, dword ptr [ebx] 
0055c48e  push ecx 
0055c48f  call dword ptr [0x5ea450] __vbaI2Var
0055c495  mov ecx, dword ptr [ebp - 0x7c] 
0055c498  mov dword ptr [ebp - 0x3dc], ebx 
0055c49e  mov ebx, dword ptr [ebp - 0xfc] 
0055c4a4  push eax 
0055c4a5  mov eax, dword ptr [ebp - 0x80] 
0055c4a8  sub esp, 0x10 
0055c4ab  mov edx, esp 
0055c4ad  mov dword ptr [edx], eax 
0055c4af  mov eax, dword ptr [ebp - 0x78] 
0055c4b2  mov dword ptr [edx + 4], ecx 
0055c4b5  mov ecx, dword ptr [ebp - 0x74] 
0055c4b8  mov dword ptr [edx + 8], eax 
0055c4bb  mov dword ptr [edx + 0xc], ecx 
0055c4be  mov edx, dword ptr [ebp - 0x3dc] 
0055c4c4  push ebx 
0055c4c5  call dword ptr [edx + 0x34] 
0055c4c8  test eax, eax 
0055c4ca  jge 0x55c4db 
0055c4cc  push 0x34 
0055c4ce  push 0x40c8d8 
0055c4d3  push ebx 
0055c4d4  push eax 
0055c4d5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055c4db  mov eax, dword ptr [esi] 
0055c4dd  push 0x40c928 
0055c4e2  push 0 
0055c4e4  push 4 
0055c4e6  push esi 
0055c4e7  call dword ptr [eax + 0x3c4] 
0055c4ed  push eax 
0055c4ee  lea ecx, [ebp - 0x60] 
0055c4f1  push ecx 
0055c4f2  call edi 
0055c4f4  push eax 
0055c4f5  lea edx, [ebp - 0x90] 
0055c4fb  push edx 
0055c4fc  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055c502  add esp, 0x10 
0055c505  push eax 
0055c506  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055c50c  push eax 
0055c50d  lea eax, [ebp - 0x64] 
0055c510  push eax 
0055c511  call edi 
0055c513  mov ebx, eax 
0055c515  mov eax, dword ptr [ebp - 0x5c] 
0055c518  mov dword ptr [ebp - 0xb8], eax 
0055c51e  mov eax, 0xa 
0055c523  mov dword ptr [ebp - 0xb0], eax 
0055c529  mov dword ptr [ebp - 0x98], eax 
0055c52f  lea edx, [ebp - 0x68] 
0055c532  push edx 
0055c533  lea eax, [ebp - 0xc0] 
0055c539  push eax 
0055c53a  lea edx, [ebp - 0xb0] 
0055c540  push edx 
0055c541  lea eax, [ebp - 0xa0] 
0055c547  push eax 
0055c548  mov dword ptr [ebp - 0x5c], 0 
0055c54f  mov dword ptr [ebp - 0xc0], 9 
0055c559  mov dword ptr [ebp - 0xa8], 0x80020004 
0055c563  mov dword ptr [ebp - 0xa0], 2 
0055c56d  mov ecx, dword ptr [ebx] 
0055c56f  push ebx 
0055c570  call dword ptr [ecx + 0x2c] 
0055c573  test eax, eax 
0055c575  jge 0x55c586 
0055c577  push 0x2c 
0055c579  push 0x40c928 
0055c57e  push ebx 
0055c57f  push eax 
0055c580  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055c586  mov eax, dword ptr [ebp - 0x68] 
0055c589  push eax 
0055c58a  lea ecx, [ebp - 0x48] 
0055c58d  push ecx 
0055c58e  mov dword ptr [ebp - 0x68], 0 
0055c595  call dword ptr [0x5ea478] __vbaVarSetObj
0055c59b  lea edx, [ebp - 0x50] 
0055c59e  push edx 
0055c59f  lea eax, [ebp - 0x4c] 
0055c5a2  push eax 
0055c5a3  push 2 
0055c5a5  call dword ptr [0x5ea484] __vbaFreeStrList
0055c5ab  add esp, 0xc 
0055c5ae  lea ecx, [ebp - 0x64] 
0055c5b1  push ecx 
0055c5b2  lea edx, [ebp - 0x60] 
0055c5b5  push edx 
0055c5b6  push 2 
0055c5b8  call dword ptr [0x5ea300] __vbaFreeObjList
0055c5be  add esp, 0xc 
0055c5c1  lea eax, [ebp - 0xc0] 
0055c5c7  push eax 
0055c5c8  lea ecx, [ebp - 0xb0] 
0055c5ce  push ecx 
0055c5cf  lea edx, [ebp - 0xa0] 
0055c5d5  push edx 
0055c5d6  lea eax, [ebp - 0x90] 
0055c5dc  push eax 
0055c5dd  lea ecx, [ebp - 0x80] 
0055c5e0  push ecx 
0055c5e1  push 5 
0055c5e3  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055c5e9  mov eax, dword ptr [0x5e136c] 
0055c5ee  add esp, 0x18 
0055c5f1  test eax, eax 
0055c5f3  jne 0x55c605 
0055c5f5  push 0x5e136c 
0055c5fa  push 0x40c8e8 
0055c5ff  call dword ptr [0x5ea460] __vbaNew2
0055c605  mov ebx, dword ptr [0x5e136c] 
0055c60b  xor edx, edx 
0055c60d  mov dx, word ptr [0x5e0088] 
0055c614  push 0x40c93c 
0055c619  mov dword ptr [ebp - 0xfc], ebx 
0055c61f  push edx 
0055c620  call dword ptr [0x5ea2b8] __vbaStrI2
0055c626  mov edx, eax 
0055c628  lea ecx, [ebp - 0x4c] 
0055c62b  call dword ptr [0x5ea4e8] __vbaStrMove
0055c631  push eax 
0055c632  call dword ptr [0x5ea318] __vbaStrCat
0055c638  mov edx, eax 
0055c63a  lea ecx, [ebp - 0x50] 
0055c63d  call dword ptr [0x5ea4e8] __vbaStrMove
0055c643  push eax 
0055c644  push 0x40e3b8 
0055c649  call dword ptr [0x5ea318] __vbaStrCat
0055c64f  mov dword ptr [ebp - 0x78], eax 
0055c652  lea eax, [ebp - 0x5c] 
0055c655  push eax 
0055c656  lea ecx, [ebp - 0x34] 
0055c659  mov dword ptr [ebp - 0x80], 8 
0055c660  mov ebx, dword ptr [ebx] 
0055c662  push ecx 
0055c663  call dword ptr [0x5ea450] __vbaI2Var
0055c669  mov ecx, dword ptr [ebp - 0x7c] 
0055c66c  mov dword ptr [ebp - 0x3e0], ebx 
0055c672  mov ebx, dword ptr [ebp - 0xfc] 
0055c678  push eax 
0055c679  mov eax, dword ptr [ebp - 0x80] 
0055c67c  sub esp, 0x10 
0055c67f  mov edx, esp 
0055c681  mov dword ptr [edx], eax 
0055c683  mov eax, dword ptr [ebp - 0x78] 
0055c686  mov dword ptr [edx + 4], ecx 
0055c689  mov ecx, dword ptr [ebp - 0x74] 
0055c68c  mov dword ptr [edx + 8], eax 
0055c68f  mov dword ptr [edx + 0xc], ecx 
0055c692  mov edx, dword ptr [ebp - 0x3e0] 
0055c698  push ebx 
0055c699  call dword ptr [edx + 0x34] 
0055c69c  test eax, eax 
0055c69e  jge 0x55c6af 
0055c6a0  push 0x34 
0055c6a2  push 0x40c8d8 
0055c6a7  push ebx 
0055c6a8  push eax 
0055c6a9  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055c6af  mov eax, dword ptr [esi] 
0055c6b1  push 0x40c928 
0055c6b6  push 0 
0055c6b8  push 4 
0055c6ba  push esi 
0055c6bb  call dword ptr [eax + 0x3c4] 
0055c6c1  push eax 
0055c6c2  lea ecx, [ebp - 0x60] 
0055c6c5  push ecx 
0055c6c6  call edi 
0055c6c8  push eax 
0055c6c9  lea edx, [ebp - 0x90] 
0055c6cf  push edx 
0055c6d0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055c6d6  add esp, 0x10 
0055c6d9  push eax 
0055c6da  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055c6e0  push eax 
0055c6e1  lea eax, [ebp - 0x64] 
0055c6e4  push eax 
0055c6e5  call edi 
0055c6e7  mov ebx, eax 
0055c6e9  mov eax, dword ptr [ebp - 0x5c] 
0055c6ec  mov dword ptr [ebp - 0xb8], eax 
0055c6f2  lea edx, [ebp - 0x68] 
0055c6f5  push edx 
0055c6f6  lea eax, [ebp - 0xc0] 
0055c6fc  push eax 
0055c6fd  lea edx, [ebp - 0xb0] 
0055c703  push edx 
0055c704  lea eax, [ebp - 0xa0] 
0055c70a  push eax 
0055c70b  mov dword ptr [ebp - 0x5c], 0 
0055c712  mov dword ptr [ebp - 0xc0], 9 
0055c71c  mov dword ptr [ebp - 0xa8], 0x80020004 
0055c726  mov dword ptr [ebp - 0xb0], 0xa 
0055c730  mov dword ptr [ebp - 0x98], 0xb 
0055c73a  mov dword ptr [ebp - 0xa0], 2 
0055c744  mov ecx, dword ptr [ebx] 
0055c746  push ebx 
0055c747  call dword ptr [ecx + 0x2c] 
0055c74a  test eax, eax 
0055c74c  jge 0x55c75d 
0055c74e  push 0x2c 
0055c750  push 0x40c928 
0055c755  push ebx 
0055c756  push eax 
0055c757  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055c75d  mov eax, dword ptr [ebp - 0x68] 
0055c760  push eax 
0055c761  lea ecx, [ebp - 0x48] 
0055c764  push ecx 
0055c765  mov dword ptr [ebp - 0x68], 0 
0055c76c  call dword ptr [0x5ea478] __vbaVarSetObj
0055c772  lea edx, [ebp - 0x50] 
0055c775  push edx 
0055c776  lea eax, [ebp - 0x4c] 
0055c779  push eax 
0055c77a  push 2 
0055c77c  call dword ptr [0x5ea484] __vbaFreeStrList
0055c782  add esp, 0xc 
0055c785  lea ecx, [ebp - 0x64] 
0055c788  push ecx 
0055c789  lea edx, [ebp - 0x60] 
0055c78c  push edx 
0055c78d  push 2 
0055c78f  call dword ptr [0x5ea300] __vbaFreeObjList
0055c795  add esp, 0xc 
0055c798  lea eax, [ebp - 0xc0] 
0055c79e  push eax 
0055c79f  lea ecx, [ebp - 0xb0] 
0055c7a5  push ecx 
0055c7a6  lea edx, [ebp - 0xa0] 
0055c7ac  push edx 
0055c7ad  lea eax, [ebp - 0x90] 
0055c7b3  push eax 
0055c7b4  lea ecx, [ebp - 0x80] 
0055c7b7  push ecx 
0055c7b8  push 5 
0055c7ba  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055c7c0  mov eax, dword ptr [0x5e136c] 
0055c7c5  add esp, 0x18 
0055c7c8  test eax, eax 
0055c7ca  jne 0x55c7dc 
0055c7cc  push 0x5e136c 
0055c7d1  push 0x40c8e8 
0055c7d6  call dword ptr [0x5ea460] __vbaNew2
0055c7dc  mov ebx, dword ptr [0x5e136c] 
0055c7e2  xor edx, edx 
0055c7e4  mov dx, word ptr [0x5e0088] 
0055c7eb  push 0x40e3e0 
0055c7f0  mov dword ptr [ebp - 0xfc], ebx 
0055c7f6  push edx 
0055c7f7  call dword ptr [0x5ea2b8] __vbaStrI2
0055c7fd  mov edx, eax 
0055c7ff  lea ecx, [ebp - 0x4c] 
0055c802  call dword ptr [0x5ea4e8] __vbaStrMove
0055c808  push eax 
0055c809  call dword ptr [0x5ea318] __vbaStrCat
0055c80f  mov edx, eax 
0055c811  lea ecx, [ebp - 0x50] 
0055c814  call dword ptr [0x5ea4e8] __vbaStrMove
0055c81a  push eax 
0055c81b  push 0x40e3f0 
0055c820  call dword ptr [0x5ea318] __vbaStrCat
0055c826  mov dword ptr [ebp - 0x78], eax 
0055c829  lea eax, [ebp - 0x5c] 
0055c82c  push eax 
0055c82d  lea ecx, [ebp - 0x34] 
0055c830  mov dword ptr [ebp - 0x80], 8 
0055c837  mov ebx, dword ptr [ebx] 
0055c839  push ecx 
0055c83a  call dword ptr [0x5ea450] __vbaI2Var
0055c840  mov ecx, dword ptr [ebp - 0x7c] 
0055c843  mov dword ptr [ebp - 0x3e4], ebx 
0055c849  mov ebx, dword ptr [ebp - 0xfc] 
0055c84f  push eax 
0055c850  mov eax, dword ptr [ebp - 0x80] 
0055c853  sub esp, 0x10 
0055c856  mov edx, esp 
0055c858  mov dword ptr [edx], eax 
0055c85a  mov eax, dword ptr [ebp - 0x78] 
0055c85d  mov dword ptr [edx + 4], ecx 
0055c860  mov ecx, dword ptr [ebp - 0x74] 
0055c863  mov dword ptr [edx + 8], eax 
0055c866  mov dword ptr [edx + 0xc], ecx 
0055c869  mov edx, dword ptr [ebp - 0x3e4] 
0055c86f  push ebx 
0055c870  call dword ptr [edx + 0x34] 
0055c873  test eax, eax 
0055c875  jge 0x55c886 
0055c877  push 0x34 
0055c879  push 0x40c8d8 
0055c87e  push ebx 
0055c87f  push eax 
0055c880  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055c886  mov eax, dword ptr [esi] 
0055c888  push 0x40c928 
0055c88d  push 0 
0055c88f  push 4 
0055c891  push esi 
0055c892  call dword ptr [eax + 0x3c4] 
0055c898  push eax 
0055c899  lea ecx, [ebp - 0x60] 
0055c89c  push ecx 
0055c89d  call edi 
0055c89f  push eax 
0055c8a0  lea edx, [ebp - 0x90] 
0055c8a6  push edx 
0055c8a7  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055c8ad  add esp, 0x10 
0055c8b0  push eax 
0055c8b1  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055c8b7  push eax 
0055c8b8  lea eax, [ebp - 0x64] 
0055c8bb  push eax 
0055c8bc  call edi 
0055c8be  mov ebx, eax 
0055c8c0  mov eax, dword ptr [ebp - 0x5c] 
0055c8c3  mov dword ptr [ebp - 0xb8], eax 
0055c8c9  lea edx, [ebp - 0x68] 
0055c8cc  push edx 
0055c8cd  lea eax, [ebp - 0xc0] 
0055c8d3  push eax 
0055c8d4  lea edx, [ebp - 0xb0] 
0055c8da  push edx 
0055c8db  lea eax, [ebp - 0xa0] 
0055c8e1  push eax 
0055c8e2  mov dword ptr [ebp - 0x5c], 0 
0055c8e9  mov dword ptr [ebp - 0xc0], 9 
0055c8f3  mov dword ptr [ebp - 0xa8], 0x80020004 
0055c8fd  mov dword ptr [ebp - 0xb0], 0xa 
0055c907  mov dword ptr [ebp - 0x98], 0xc 
0055c911  mov dword ptr [ebp - 0xa0], 2 
0055c91b  mov ecx, dword ptr [ebx] 
0055c91d  push ebx 
0055c91e  call dword ptr [ecx + 0x2c] 
0055c921  test eax, eax 
0055c923  jge 0x55c934 
0055c925  push 0x2c 
0055c927  push 0x40c928 
0055c92c  push ebx 
0055c92d  push eax 
0055c92e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055c934  mov eax, dword ptr [ebp - 0x68] 
0055c937  push eax 
0055c938  lea ecx, [ebp - 0x48] 
0055c93b  push ecx 
0055c93c  mov dword ptr [ebp - 0x68], 0 
0055c943  call dword ptr [0x5ea478] __vbaVarSetObj
0055c949  lea edx, [ebp - 0x50] 
0055c94c  push edx 
0055c94d  lea eax, [ebp - 0x4c] 
0055c950  push eax 
0055c951  push 2 
0055c953  call dword ptr [0x5ea484] __vbaFreeStrList
0055c959  add esp, 0xc 
0055c95c  lea ecx, [ebp - 0x64] 
0055c95f  push ecx 
0055c960  lea edx, [ebp - 0x60] 
0055c963  push edx 
0055c964  push 2 
0055c966  call dword ptr [0x5ea300] __vbaFreeObjList
0055c96c  add esp, 0xc 
0055c96f  lea eax, [ebp - 0xc0] 
0055c975  push eax 
0055c976  lea ecx, [ebp - 0xb0] 
0055c97c  push ecx 
0055c97d  lea edx, [ebp - 0xa0] 
0055c983  push edx 
0055c984  lea eax, [ebp - 0x90] 
0055c98a  push eax 
0055c98b  lea ecx, [ebp - 0x80] 
0055c98e  push ecx 
0055c98f  push 5 
0055c991  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055c997  mov eax, dword ptr [0x5e136c] 
0055c99c  add esp, 0x18 
0055c99f  test eax, eax 
0055c9a1  jne 0x55c9b3 
0055c9a3  push 0x5e136c 
0055c9a8  push 0x40c8e8 
0055c9ad  call dword ptr [0x5ea460] __vbaNew2
0055c9b3  mov ebx, dword ptr [0x5e136c] 
0055c9b9  xor edx, edx 
0055c9bb  mov dx, word ptr [0x5e0088] 
0055c9c2  push 0x40e3e0 
0055c9c7  mov dword ptr [ebp - 0xfc], ebx 
0055c9cd  push edx 
0055c9ce  call dword ptr [0x5ea2b8] __vbaStrI2
0055c9d4  mov edx, eax 
0055c9d6  lea ecx, [ebp - 0x4c] 
0055c9d9  call dword ptr [0x5ea4e8] __vbaStrMove
0055c9df  push eax 
0055c9e0  call dword ptr [0x5ea318] __vbaStrCat
0055c9e6  mov edx, eax 
0055c9e8  lea ecx, [ebp - 0x50] 
0055c9eb  call dword ptr [0x5ea4e8] __vbaStrMove
0055c9f1  push eax 
0055c9f2  push 0x40e40c 
0055c9f7  call dword ptr [0x5ea318] __vbaStrCat
0055c9fd  mov dword ptr [ebp - 0x78], eax 
0055ca00  lea eax, [ebp - 0x5c] 
0055ca03  push eax 
0055ca04  lea ecx, [ebp - 0x34] 
0055ca07  mov dword ptr [ebp - 0x80], 8 
0055ca0e  mov ebx, dword ptr [ebx] 
0055ca10  push ecx 
0055ca11  call dword ptr [0x5ea450] __vbaI2Var
0055ca17  mov ecx, dword ptr [ebp - 0x7c] 
0055ca1a  mov dword ptr [ebp - 0x3e8], ebx 
0055ca20  mov ebx, dword ptr [ebp - 0xfc] 
0055ca26  push eax 
0055ca27  mov eax, dword ptr [ebp - 0x80] 
0055ca2a  sub esp, 0x10 
0055ca2d  mov edx, esp 
0055ca2f  mov dword ptr [edx], eax 
0055ca31  mov eax, dword ptr [ebp - 0x78] 
0055ca34  mov dword ptr [edx + 4], ecx 
0055ca37  mov ecx, dword ptr [ebp - 0x74] 
0055ca3a  mov dword ptr [edx + 8], eax 
0055ca3d  mov dword ptr [edx + 0xc], ecx 
0055ca40  mov edx, dword ptr [ebp - 0x3e8] 
0055ca46  push ebx 
0055ca47  call dword ptr [edx + 0x34] 
0055ca4a  test eax, eax 
0055ca4c  jge 0x55ca5d 
0055ca4e  push 0x34 
0055ca50  push 0x40c8d8 
0055ca55  push ebx 
0055ca56  push eax 
0055ca57  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ca5d  mov eax, dword ptr [esi] 
0055ca5f  push 0x40c928 
0055ca64  push 0 
0055ca66  push 4 
0055ca68  push esi 
0055ca69  call dword ptr [eax + 0x3c4] 
0055ca6f  push eax 
0055ca70  lea ecx, [ebp - 0x60] 
0055ca73  push ecx 
0055ca74  call edi 
0055ca76  push eax 
0055ca77  lea edx, [ebp - 0x90] 
0055ca7d  push edx 
0055ca7e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055ca84  add esp, 0x10 
0055ca87  push eax 
0055ca88  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055ca8e  push eax 
0055ca8f  lea eax, [ebp - 0x64] 
0055ca92  push eax 
0055ca93  call edi 
0055ca95  mov ebx, eax 
0055ca97  mov eax, dword ptr [ebp - 0x5c] 
0055ca9a  mov dword ptr [ebp - 0xb8], eax 
0055caa0  lea edx, [ebp - 0x68] 
0055caa3  push edx 
0055caa4  lea eax, [ebp - 0xc0] 
0055caaa  push eax 
0055caab  lea edx, [ebp - 0xb0] 
0055cab1  push edx 
0055cab2  lea eax, [ebp - 0xa0] 
0055cab8  push eax 
0055cab9  mov dword ptr [ebp - 0x5c], 0 
0055cac0  mov dword ptr [ebp - 0xc0], 9 
0055caca  mov dword ptr [ebp - 0xa8], 0x80020004 
0055cad4  mov dword ptr [ebp - 0xb0], 0xa 
0055cade  mov dword ptr [ebp - 0x98], 0xd 
0055cae8  mov dword ptr [ebp - 0xa0], 2 
0055caf2  mov ecx, dword ptr [ebx] 
0055caf4  push ebx 
0055caf5  call dword ptr [ecx + 0x2c] 
0055caf8  test eax, eax 
0055cafa  jge 0x55cb0b 
0055cafc  push 0x2c 
0055cafe  push 0x40c928 
0055cb03  push ebx 
0055cb04  push eax 
0055cb05  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055cb0b  mov eax, dword ptr [ebp - 0x68] 
0055cb0e  push eax 
0055cb0f  lea ecx, [ebp - 0x48] 
0055cb12  push ecx 
0055cb13  mov dword ptr [ebp - 0x68], 0 
0055cb1a  call dword ptr [0x5ea478] __vbaVarSetObj
0055cb20  lea edx, [ebp - 0x50] 
0055cb23  push edx 
0055cb24  lea eax, [ebp - 0x4c] 
0055cb27  push eax 
0055cb28  push 2 
0055cb2a  call dword ptr [0x5ea484] __vbaFreeStrList
0055cb30  add esp, 0xc 
0055cb33  lea ecx, [ebp - 0x64] 
0055cb36  push ecx 
0055cb37  lea edx, [ebp - 0x60] 
0055cb3a  push edx 
0055cb3b  push 2 
0055cb3d  call dword ptr [0x5ea300] __vbaFreeObjList
0055cb43  add esp, 0xc 
0055cb46  lea eax, [ebp - 0xc0] 
0055cb4c  push eax 
0055cb4d  lea ecx, [ebp - 0xb0] 
0055cb53  push ecx 
0055cb54  lea edx, [ebp - 0xa0] 
0055cb5a  push edx 
0055cb5b  lea eax, [ebp - 0x90] 
0055cb61  push eax 
0055cb62  lea ecx, [ebp - 0x80] 
0055cb65  push ecx 
0055cb66  push 5 
0055cb68  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055cb6e  mov eax, dword ptr [0x5e136c] 
0055cb73  add esp, 0x18 
0055cb76  test eax, eax 
0055cb78  jne 0x55cb8a 
0055cb7a  push 0x5e136c 
0055cb7f  push 0x40c8e8 
0055cb84  call dword ptr [0x5ea460] __vbaNew2
0055cb8a  mov ebx, dword ptr [0x5e136c] 
0055cb90  xor edx, edx 
0055cb92  mov dx, word ptr [0x5e0088] 
0055cb99  push 0x40e428 
0055cb9e  mov dword ptr [ebp - 0xfc], ebx 
0055cba4  push edx 
0055cba5  call dword ptr [0x5ea2b8] __vbaStrI2
0055cbab  mov edx, eax 
0055cbad  lea ecx, [ebp - 0x4c] 
0055cbb0  call dword ptr [0x5ea4e8] __vbaStrMove
0055cbb6  push eax 
0055cbb7  call dword ptr [0x5ea318] __vbaStrCat
0055cbbd  mov edx, eax 
0055cbbf  lea ecx, [ebp - 0x50] 
0055cbc2  call dword ptr [0x5ea4e8] __vbaStrMove
0055cbc8  push eax 
0055cbc9  push 0x40e440 
0055cbce  call dword ptr [0x5ea318] __vbaStrCat
0055cbd4  mov dword ptr [ebp - 0x78], eax 
0055cbd7  lea eax, [ebp - 0x5c] 
0055cbda  push eax 
0055cbdb  lea ecx, [ebp - 0x34] 
0055cbde  mov dword ptr [ebp - 0x80], 8 
0055cbe5  mov ebx, dword ptr [ebx] 
0055cbe7  push ecx 
0055cbe8  call dword ptr [0x5ea450] __vbaI2Var
0055cbee  mov ecx, dword ptr [ebp - 0x7c] 
0055cbf1  mov dword ptr [ebp - 0x3ec], ebx 
0055cbf7  mov ebx, dword ptr [ebp - 0xfc] 
0055cbfd  push eax 
0055cbfe  mov eax, dword ptr [ebp - 0x80] 
0055cc01  sub esp, 0x10 
0055cc04  mov edx, esp 
0055cc06  mov dword ptr [edx], eax 
0055cc08  mov eax, dword ptr [ebp - 0x78] 
0055cc0b  mov dword ptr [edx + 4], ecx 
0055cc0e  mov ecx, dword ptr [ebp - 0x74] 
0055cc11  mov dword ptr [edx + 8], eax 
0055cc14  mov dword ptr [edx + 0xc], ecx 
0055cc17  mov edx, dword ptr [ebp - 0x3ec] 
0055cc1d  push ebx 
0055cc1e  call dword ptr [edx + 0x34] 
0055cc21  test eax, eax 
0055cc23  jge 0x55cc34 
0055cc25  push 0x34 
0055cc27  push 0x40c8d8 
0055cc2c  push ebx 
0055cc2d  push eax 
0055cc2e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055cc34  mov eax, dword ptr [esi] 
0055cc36  push 0x40c928 
0055cc3b  push 0 
0055cc3d  push 4 
0055cc3f  push esi 
0055cc40  call dword ptr [eax + 0x3c4] 
0055cc46  push eax 
0055cc47  lea ecx, [ebp - 0x60] 
0055cc4a  push ecx 
0055cc4b  call edi 
0055cc4d  push eax 
0055cc4e  lea edx, [ebp - 0x90] 
0055cc54  push edx 
0055cc55  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055cc5b  add esp, 0x10 
0055cc5e  push eax 
0055cc5f  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055cc65  push eax 
0055cc66  lea eax, [ebp - 0x64] 
0055cc69  push eax 
0055cc6a  call edi 
0055cc6c  mov ebx, eax 
0055cc6e  mov eax, dword ptr [ebp - 0x5c] 
0055cc71  mov dword ptr [ebp - 0xb8], eax 
0055cc77  lea edx, [ebp - 0x68] 
0055cc7a  push edx 
0055cc7b  lea eax, [ebp - 0xc0] 
0055cc81  push eax 
0055cc82  lea edx, [ebp - 0xb0] 
0055cc88  push edx 
0055cc89  lea eax, [ebp - 0xa0] 
0055cc8f  push eax 
0055cc90  mov dword ptr [ebp - 0x5c], 0 
0055cc97  mov dword ptr [ebp - 0xc0], 9 
0055cca1  mov dword ptr [ebp - 0xa8], 0x80020004 
0055ccab  mov dword ptr [ebp - 0xb0], 0xa 
0055ccb5  mov dword ptr [ebp - 0x98], 0xe 
0055ccbf  mov dword ptr [ebp - 0xa0], 2 
0055ccc9  mov ecx, dword ptr [ebx] 
0055cccb  push ebx 
0055cccc  call dword ptr [ecx + 0x2c] 
0055cccf  test eax, eax 
0055ccd1  jge 0x55cce2 
0055ccd3  push 0x2c 
0055ccd5  push 0x40c928 
0055ccda  push ebx 
0055ccdb  push eax 
0055ccdc  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055cce2  mov eax, dword ptr [ebp - 0x68] 
0055cce5  push eax 
0055cce6  lea ecx, [ebp - 0x48] 
0055cce9  push ecx 
0055ccea  mov dword ptr [ebp - 0x68], 0 
0055ccf1  call dword ptr [0x5ea478] __vbaVarSetObj
0055ccf7  lea edx, [ebp - 0x50] 
0055ccfa  push edx 
0055ccfb  lea eax, [ebp - 0x4c] 
0055ccfe  push eax 
0055ccff  push 2 
0055cd01  call dword ptr [0x5ea484] __vbaFreeStrList
0055cd07  add esp, 0xc 
0055cd0a  lea ecx, [ebp - 0x64] 
0055cd0d  push ecx 
0055cd0e  lea edx, [ebp - 0x60] 
0055cd11  push edx 
0055cd12  push 2 
0055cd14  call dword ptr [0x5ea300] __vbaFreeObjList
0055cd1a  add esp, 0xc 
0055cd1d  lea eax, [ebp - 0xc0] 
0055cd23  push eax 
0055cd24  lea ecx, [ebp - 0xb0] 
0055cd2a  push ecx 
0055cd2b  lea edx, [ebp - 0xa0] 
0055cd31  push edx 
0055cd32  lea eax, [ebp - 0x90] 
0055cd38  push eax 
0055cd39  lea ecx, [ebp - 0x80] 
0055cd3c  push ecx 
0055cd3d  push 5 
0055cd3f  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055cd45  mov edx, dword ptr [esi] 
0055cd47  add esp, 0x18 
0055cd4a  push esi 
0055cd4b  call dword ptr [edx + 0x308] 
0055cd51  push eax 
0055cd52  lea eax, [ebp - 0x60] 
0055cd55  push eax 
0055cd56  call edi 
0055cd58  lea edx, [ebp - 0x64] 
0055cd5b  push edx 
0055cd5c  mov ebx, eax 
0055cd5e  mov ecx, dword ptr [ebx] 
0055cd60  push 3 
0055cd62  push ebx 
0055cd63  call dword ptr [ecx + 0x40] 
0055cd66  test eax, eax 
0055cd68  jge 0x55cd79 
0055cd6a  push 0x40 
0055cd6c  push 0x40dadc 
0055cd71  push ebx 
0055cd72  push eax 
0055cd73  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055cd79  mov eax, dword ptr [ebp - 0x64] 
0055cd7c  mov dword ptr [ebp - 0x10c], eax 
0055cd82  mov eax, dword ptr [0x5e136c] 
0055cd87  test eax, eax 
0055cd89  jne 0x55cd9b 
0055cd8b  push 0x5e136c 
0055cd90  push 0x40c8e8 
0055cd95  call dword ptr [0x5ea460] __vbaNew2
0055cd9b  mov ebx, dword ptr [0x5e136c] 
0055cda1  push 0x40e454 
0055cda6  push 0x40e46c 
0055cdab  mov dword ptr [ebp - 0xfc], ebx 
0055cdb1  call dword ptr [0x5ea318] __vbaStrCat
0055cdb7  lea ecx, [ebp - 0x5c] 
0055cdba  push ecx 
0055cdbb  lea edx, [ebp - 0x34] 
0055cdbe  mov dword ptr [ebp - 0x78], eax 
0055cdc1  mov dword ptr [ebp - 0x80], 8 
0055cdc8  mov ebx, dword ptr [ebx] 
0055cdca  push edx 
0055cdcb  call dword ptr [0x5ea450] __vbaI2Var
0055cdd1  mov ecx, dword ptr [ebp - 0x80] 
0055cdd4  mov edx, dword ptr [ebp - 0x7c] 
0055cdd7  mov dword ptr [ebp - 0x3f0], ebx 
0055cddd  mov ebx, dword ptr [ebp - 0xfc] 
0055cde3  push eax 
0055cde4  sub esp, 0x10 
0055cde7  mov eax, esp 
0055cde9  mov dword ptr [eax], ecx 
0055cdeb  mov ecx, dword ptr [ebp - 0x78] 
0055cdee  mov dword ptr [eax + 4], edx 
0055cdf1  mov edx, dword ptr [ebp - 0x74] 
0055cdf4  mov dword ptr [eax + 8], ecx 
0055cdf7  mov dword ptr [eax + 0xc], edx 
0055cdfa  mov eax, dword ptr [ebp - 0x3f0] 
0055ce00  push ebx 
0055ce01  call dword ptr [eax + 0x34] 
0055ce04  test eax, eax 
0055ce06  jge 0x55ce17 
0055ce08  push 0x34 
0055ce0a  push 0x40c8d8 
0055ce0f  push ebx 
0055ce10  push eax 
0055ce11  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ce17  mov eax, dword ptr [ebp - 0x5c] 
0055ce1a  mov ecx, dword ptr [ebp - 0x10c] 
0055ce20  push eax 
0055ce21  lea edx, [ebp - 0x68] 
0055ce24  mov dword ptr [ebp - 0x5c], 0 
0055ce2b  mov ebx, dword ptr [ecx] 
0055ce2d  push edx 
0055ce2e  call edi 
0055ce30  push eax 
0055ce31  mov dword ptr [ebp - 0x3f4], ebx 
0055ce37  mov ebx, dword ptr [ebp - 0x10c] 
0055ce3d  mov eax, dword ptr [ebp - 0x3f4] 
0055ce43  push ebx 
0055ce44  call dword ptr [eax + 0x64] 
0055ce47  test eax, eax 
0055ce49  jge 0x55ce5a 
0055ce4b  push 0x64 
0055ce4d  push 0x40d8e0 
0055ce52  push ebx 
0055ce53  push eax 
0055ce54  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ce5a  lea ecx, [ebp - 0x64] 
0055ce5d  push ecx 
0055ce5e  lea edx, [ebp - 0x68] 
0055ce61  push edx 
0055ce62  lea eax, [ebp - 0x60] 
0055ce65  push eax 
0055ce66  push 3 
0055ce68  call dword ptr [0x5ea300] __vbaFreeObjList
0055ce6e  add esp, 0x10 
0055ce71  lea ecx, [ebp - 0x80] 
0055ce74  call dword ptr [0x5ea2d8] __vbaFreeVar
0055ce7a  mov ecx, dword ptr [esi] 
0055ce7c  push esi 
0055ce7d  call dword ptr [ecx + 0x308] 
0055ce83  push eax 
0055ce84  lea edx, [ebp - 0x60] 
0055ce87  push edx 
0055ce88  call edi 
0055ce8a  lea ecx, [ebp - 0x64] 
0055ce8d  push ecx 
0055ce8e  mov ebx, eax 
0055ce90  mov eax, dword ptr [ebx] 
0055ce92  push 4 
0055ce94  push ebx 
0055ce95  call dword ptr [eax + 0x40] 
0055ce98  test eax, eax 
0055ce9a  jge 0x55ceab 
0055ce9c  push 0x40 
0055ce9e  push 0x40dadc 
0055cea3  push ebx 
0055cea4  push eax 
0055cea5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ceab  mov eax, dword ptr [0x5e136c] 
0055ceb0  test eax, eax 
0055ceb2  mov edx, dword ptr [ebp - 0x64] 
0055ceb5  mov dword ptr [ebp - 0x10c], edx 
0055cebb  jne 0x55cecd 
0055cebd  push 0x5e136c 
0055cec2  push 0x40c8e8 
0055cec7  call dword ptr [0x5ea460] __vbaNew2
0055cecd  mov ebx, dword ptr [0x5e136c] 
0055ced3  push 0x40e454 
0055ced8  push 0x40e494 
0055cedd  mov dword ptr [ebp - 0xfc], ebx 
0055cee3  call dword ptr [0x5ea318] __vbaStrCat
0055cee9  mov dword ptr [ebp - 0x78], eax 
0055ceec  lea eax, [ebp - 0x5c] 
0055ceef  push eax 
0055cef0  lea ecx, [ebp - 0x34] 
0055cef3  mov dword ptr [ebp - 0x80], 8 
0055cefa  mov ebx, dword ptr [ebx] 
0055cefc  push ecx 
0055cefd  call dword ptr [0x5ea450] __vbaI2Var
0055cf03  mov ecx, dword ptr [ebp - 0x7c] 
0055cf06  mov dword ptr [ebp - 0x3f8], ebx 
0055cf0c  mov ebx, dword ptr [ebp - 0xfc] 
0055cf12  push eax 
0055cf13  mov eax, dword ptr [ebp - 0x80] 
0055cf16  sub esp, 0x10 
0055cf19  mov edx, esp 
0055cf1b  mov dword ptr [edx], eax 
0055cf1d  mov eax, dword ptr [ebp - 0x78] 
0055cf20  mov dword ptr [edx + 4], ecx 
0055cf23  mov ecx, dword ptr [ebp - 0x74] 
0055cf26  mov dword ptr [edx + 8], eax 
0055cf29  mov dword ptr [edx + 0xc], ecx 
0055cf2c  mov edx, dword ptr [ebp - 0x3f8] 
0055cf32  push ebx 
0055cf33  call dword ptr [edx + 0x34] 
0055cf36  test eax, eax 
0055cf38  jge 0x55cf49 
0055cf3a  push 0x34 
0055cf3c  push 0x40c8d8 
0055cf41  push ebx 
0055cf42  push eax 
0055cf43  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055cf49  mov eax, dword ptr [ebp - 0x5c] 
0055cf4c  mov ecx, dword ptr [ebp - 0x10c] 
0055cf52  push eax 
0055cf53  lea edx, [ebp - 0x68] 
0055cf56  mov dword ptr [ebp - 0x5c], 0 
0055cf5d  mov ebx, dword ptr [ecx] 
0055cf5f  push edx 
0055cf60  call edi 
0055cf62  push eax 
0055cf63  mov dword ptr [ebp - 0x3fc], ebx 
0055cf69  mov ebx, dword ptr [ebp - 0x10c] 
0055cf6f  mov eax, dword ptr [ebp - 0x3fc] 
0055cf75  push ebx 
0055cf76  call dword ptr [eax + 0x64] 
0055cf79  test eax, eax 
0055cf7b  jge 0x55cf8c 
0055cf7d  push 0x64 
0055cf7f  push 0x40d8e0 
0055cf84  push ebx 
0055cf85  push eax 
0055cf86  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055cf8c  lea ecx, [ebp - 0x64] 
0055cf8f  push ecx 
0055cf90  lea edx, [ebp - 0x68] 
0055cf93  push edx 
0055cf94  lea eax, [ebp - 0x60] 
0055cf97  push eax 
0055cf98  push 3 
0055cf9a  call dword ptr [0x5ea300] __vbaFreeObjList
0055cfa0  add esp, 0x10 
0055cfa3  lea ecx, [ebp - 0x80] 
0055cfa6  call dword ptr [0x5ea2d8] __vbaFreeVar
0055cfac  mov ecx, dword ptr [esi] 
0055cfae  push esi 
0055cfaf  call dword ptr [ecx + 0x308] 
0055cfb5  push eax 
0055cfb6  lea edx, [ebp - 0x60] 
0055cfb9  push edx 
0055cfba  call edi 
0055cfbc  lea ecx, [ebp - 0x64] 
0055cfbf  push ecx 
0055cfc0  mov ebx, eax 
0055cfc2  mov eax, dword ptr [ebx] 
0055cfc4  push 1 
0055cfc6  push ebx 
0055cfc7  call dword ptr [eax + 0x40] 
0055cfca  test eax, eax 
0055cfcc  jge 0x55cfdd 
0055cfce  push 0x40 
0055cfd0  push 0x40dadc 
0055cfd5  push ebx 
0055cfd6  push eax 
0055cfd7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055cfdd  mov eax, dword ptr [0x5e136c] 
0055cfe2  test eax, eax 
0055cfe4  mov edx, dword ptr [ebp - 0x64] 
0055cfe7  mov dword ptr [ebp - 0x10c], edx 
0055cfed  jne 0x55cfff 
0055cfef  push 0x5e136c 
0055cff4  push 0x40c8e8 
0055cff9  call dword ptr [0x5ea460] __vbaNew2
0055cfff  mov ebx, dword ptr [0x5e136c] 
0055d005  push 0x40e454 
0055d00a  push 0x40e4bc 
0055d00f  mov dword ptr [ebp - 0xfc], ebx 
0055d015  call dword ptr [0x5ea318] __vbaStrCat
0055d01b  mov dword ptr [ebp - 0x78], eax 
0055d01e  lea eax, [ebp - 0x5c] 
0055d021  push eax 
0055d022  lea ecx, [ebp - 0x34] 
0055d025  mov dword ptr [ebp - 0x80], 8 
0055d02c  mov ebx, dword ptr [ebx] 
0055d02e  push ecx 
0055d02f  call dword ptr [0x5ea450] __vbaI2Var
0055d035  mov ecx, dword ptr [ebp - 0x7c] 
0055d038  mov dword ptr [ebp - 0x400], ebx 
0055d03e  mov ebx, dword ptr [ebp - 0xfc] 
0055d044  push eax 
0055d045  mov eax, dword ptr [ebp - 0x80] 
0055d048  sub esp, 0x10 
0055d04b  mov edx, esp 
0055d04d  mov dword ptr [edx], eax 
0055d04f  mov eax, dword ptr [ebp - 0x78] 
0055d052  mov dword ptr [edx + 4], ecx 
0055d055  mov ecx, dword ptr [ebp - 0x74] 
0055d058  mov dword ptr [edx + 8], eax 
0055d05b  mov dword ptr [edx + 0xc], ecx 
0055d05e  mov edx, dword ptr [ebp - 0x400] 
0055d064  push ebx 
0055d065  call dword ptr [edx + 0x34] 
0055d068  test eax, eax 
0055d06a  jge 0x55d07b 
0055d06c  push 0x34 
0055d06e  push 0x40c8d8 
0055d073  push ebx 
0055d074  push eax 
0055d075  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d07b  mov eax, dword ptr [ebp - 0x5c] 
0055d07e  mov ecx, dword ptr [ebp - 0x10c] 
0055d084  push eax 
0055d085  lea edx, [ebp - 0x68] 
0055d088  mov dword ptr [ebp - 0x5c], 0 
0055d08f  mov ebx, dword ptr [ecx] 
0055d091  push edx 
0055d092  call edi 
0055d094  push eax 
0055d095  mov dword ptr [ebp - 0x404], ebx 
0055d09b  mov ebx, dword ptr [ebp - 0x10c] 
0055d0a1  mov eax, dword ptr [ebp - 0x404] 
0055d0a7  push ebx 
0055d0a8  call dword ptr [eax + 0x64] 
0055d0ab  test eax, eax 
0055d0ad  jge 0x55d0be 
0055d0af  push 0x64 
0055d0b1  push 0x40d8e0 
0055d0b6  push ebx 
0055d0b7  push eax 
0055d0b8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d0be  lea ecx, [ebp - 0x64] 
0055d0c1  push ecx 
0055d0c2  lea edx, [ebp - 0x68] 
0055d0c5  push edx 
0055d0c6  lea eax, [ebp - 0x60] 
0055d0c9  push eax 
0055d0ca  push 3 
0055d0cc  call dword ptr [0x5ea300] __vbaFreeObjList
0055d0d2  add esp, 0x10 
0055d0d5  lea ecx, [ebp - 0x80] 
0055d0d8  call dword ptr [0x5ea2d8] __vbaFreeVar
0055d0de  mov ecx, dword ptr [esi] 
0055d0e0  push esi 
0055d0e1  call dword ptr [ecx + 0x308] 
0055d0e7  push eax 
0055d0e8  lea edx, [ebp - 0x60] 
0055d0eb  push edx 
0055d0ec  call edi 
0055d0ee  lea ecx, [ebp - 0x64] 
0055d0f1  push ecx 
0055d0f2  mov ebx, eax 
0055d0f4  mov eax, dword ptr [ebx] 
0055d0f6  push 2 
0055d0f8  push ebx 
0055d0f9  call dword ptr [eax + 0x40] 
0055d0fc  test eax, eax 
0055d0fe  jge 0x55d10f 
0055d100  push 0x40 
0055d102  push 0x40dadc 
0055d107  push ebx 
0055d108  push eax 
0055d109  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d10f  mov eax, dword ptr [0x5e136c] 
0055d114  test eax, eax 
0055d116  mov edx, dword ptr [ebp - 0x64] 
0055d119  mov dword ptr [ebp - 0x10c], edx 
0055d11f  jne 0x55d131 
0055d121  push 0x5e136c 
0055d126  push 0x40c8e8 
0055d12b  call dword ptr [0x5ea460] __vbaNew2
0055d131  mov ebx, dword ptr [0x5e136c] 
0055d137  push 0x40e454 
0055d13c  push 0x40e4e4 
0055d141  mov dword ptr [ebp - 0xfc], ebx 
0055d147  call dword ptr [0x5ea318] __vbaStrCat
0055d14d  mov dword ptr [ebp - 0x78], eax 
0055d150  lea eax, [ebp - 0x5c] 
0055d153  push eax 
0055d154  lea ecx, [ebp - 0x34] 
0055d157  mov dword ptr [ebp - 0x80], 8 
0055d15e  mov ebx, dword ptr [ebx] 
0055d160  push ecx 
0055d161  call dword ptr [0x5ea450] __vbaI2Var
0055d167  mov ecx, dword ptr [ebp - 0x7c] 
0055d16a  mov dword ptr [ebp - 0x408], ebx 
0055d170  mov ebx, dword ptr [ebp - 0xfc] 
0055d176  push eax 
0055d177  mov eax, dword ptr [ebp - 0x80] 
0055d17a  sub esp, 0x10 
0055d17d  mov edx, esp 
0055d17f  mov dword ptr [edx], eax 
0055d181  mov eax, dword ptr [ebp - 0x78] 
0055d184  mov dword ptr [edx + 4], ecx 
0055d187  mov ecx, dword ptr [ebp - 0x74] 
0055d18a  mov dword ptr [edx + 8], eax 
0055d18d  mov dword ptr [edx + 0xc], ecx 
0055d190  mov edx, dword ptr [ebp - 0x408] 
0055d196  push ebx 
0055d197  call dword ptr [edx + 0x34] 
0055d19a  test eax, eax 
0055d19c  jge 0x55d1ad 
0055d19e  push 0x34 
0055d1a0  push 0x40c8d8 
0055d1a5  push ebx 
0055d1a6  push eax 
0055d1a7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d1ad  mov eax, dword ptr [ebp - 0x5c] 
0055d1b0  mov ecx, dword ptr [ebp - 0x10c] 
0055d1b6  push eax 
0055d1b7  lea edx, [ebp - 0x68] 
0055d1ba  mov dword ptr [ebp - 0x5c], 0 
0055d1c1  mov ebx, dword ptr [ecx] 
0055d1c3  push edx 
0055d1c4  call edi 
0055d1c6  push eax 
0055d1c7  mov dword ptr [ebp - 0x40c], ebx 
0055d1cd  mov ebx, dword ptr [ebp - 0x10c] 
0055d1d3  mov eax, dword ptr [ebp - 0x40c] 
0055d1d9  push ebx 
0055d1da  call dword ptr [eax + 0x64] 
0055d1dd  test eax, eax 
0055d1df  jge 0x55d1f0 
0055d1e1  push 0x64 
0055d1e3  push 0x40d8e0 
0055d1e8  push ebx 
0055d1e9  push eax 
0055d1ea  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d1f0  lea ecx, [ebp - 0x64] 
0055d1f3  push ecx 
0055d1f4  lea edx, [ebp - 0x68] 
0055d1f7  push edx 
0055d1f8  lea eax, [ebp - 0x60] 
0055d1fb  push eax 
0055d1fc  push 3 
0055d1fe  call dword ptr [0x5ea300] __vbaFreeObjList
0055d204  add esp, 0x10 
0055d207  lea ecx, [ebp - 0x80] 
0055d20a  call dword ptr [0x5ea2d8] __vbaFreeVar
0055d210  mov ecx, dword ptr [esi] 
0055d212  push esi 
0055d213  call dword ptr [ecx + 0x308] 
0055d219  push eax 
0055d21a  lea edx, [ebp - 0x60] 
0055d21d  push edx 
0055d21e  call edi 
0055d220  lea ecx, [ebp - 0x64] 
0055d223  push ecx 
0055d224  mov ebx, eax 
0055d226  mov eax, dword ptr [ebx] 
0055d228  push 6 
0055d22a  push ebx 
0055d22b  call dword ptr [eax + 0x40] 
0055d22e  test eax, eax 
0055d230  jge 0x55d241 
0055d232  push 0x40 
0055d234  push 0x40dadc 
0055d239  push ebx 
0055d23a  push eax 
0055d23b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d241  mov eax, dword ptr [0x5e136c] 
0055d246  test eax, eax 
0055d248  mov edx, dword ptr [ebp - 0x64] 
0055d24b  mov dword ptr [ebp - 0x10c], edx 
0055d251  jne 0x55d263 
0055d253  push 0x5e136c 
0055d258  push 0x40c8e8 
0055d25d  call dword ptr [0x5ea460] __vbaNew2
0055d263  mov ebx, dword ptr [0x5e136c] 
0055d269  push 0x40e454 
0055d26e  push 0x40e50c 
0055d273  mov dword ptr [ebp - 0xfc], ebx 
0055d279  call dword ptr [0x5ea318] __vbaStrCat
0055d27f  mov dword ptr [ebp - 0x78], eax 
0055d282  lea eax, [ebp - 0x5c] 
0055d285  push eax 
0055d286  lea ecx, [ebp - 0x34] 
0055d289  mov dword ptr [ebp - 0x80], 8 
0055d290  mov ebx, dword ptr [ebx] 
0055d292  push ecx 
0055d293  call dword ptr [0x5ea450] __vbaI2Var
0055d299  mov ecx, dword ptr [ebp - 0x7c] 
0055d29c  mov dword ptr [ebp - 0x410], ebx 
0055d2a2  mov ebx, dword ptr [ebp - 0xfc] 
0055d2a8  push eax 
0055d2a9  mov eax, dword ptr [ebp - 0x80] 
0055d2ac  sub esp, 0x10 
0055d2af  mov edx, esp 
0055d2b1  mov dword ptr [edx], eax 
0055d2b3  mov eax, dword ptr [ebp - 0x78] 
0055d2b6  mov dword ptr [edx + 4], ecx 
0055d2b9  mov ecx, dword ptr [ebp - 0x74] 
0055d2bc  mov dword ptr [edx + 8], eax 
0055d2bf  mov dword ptr [edx + 0xc], ecx 
0055d2c2  mov edx, dword ptr [ebp - 0x410] 
0055d2c8  push ebx 
0055d2c9  call dword ptr [edx + 0x34] 
0055d2cc  test eax, eax 
0055d2ce  jge 0x55d2df 
0055d2d0  push 0x34 
0055d2d2  push 0x40c8d8 
0055d2d7  push ebx 
0055d2d8  push eax 
0055d2d9  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d2df  mov eax, dword ptr [ebp - 0x5c] 
0055d2e2  mov ecx, dword ptr [ebp - 0x10c] 
0055d2e8  push eax 
0055d2e9  lea edx, [ebp - 0x68] 
0055d2ec  mov dword ptr [ebp - 0x5c], 0 
0055d2f3  mov ebx, dword ptr [ecx] 
0055d2f5  push edx 
0055d2f6  call edi 
0055d2f8  push eax 
0055d2f9  mov dword ptr [ebp - 0x414], ebx 
0055d2ff  mov ebx, dword ptr [ebp - 0x10c] 
0055d305  mov eax, dword ptr [ebp - 0x414] 
0055d30b  push ebx 
0055d30c  call dword ptr [eax + 0x64] 
0055d30f  test eax, eax 
0055d311  jge 0x55d322 
0055d313  push 0x64 
0055d315  push 0x40d8e0 
0055d31a  push ebx 
0055d31b  push eax 
0055d31c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d322  lea ecx, [ebp - 0x64] 
0055d325  push ecx 
0055d326  lea edx, [ebp - 0x68] 
0055d329  push edx 
0055d32a  lea eax, [ebp - 0x60] 
0055d32d  push eax 
0055d32e  push 3 
0055d330  call dword ptr [0x5ea300] __vbaFreeObjList
0055d336  add esp, 0x10 
0055d339  lea ecx, [ebp - 0x80] 
0055d33c  call dword ptr [0x5ea2d8] __vbaFreeVar
0055d342  mov ebx, dword ptr [0x5ea3fc] 
0055d348  mov ecx, 6 
0055d34d  call ebx 
0055d34f  mov ecx, 1 
0055d354  mov byte ptr [ebp - 0x128], al 
0055d35a  call ebx 
0055d35c  mov byte ptr [esi + 0x3c], al 
0055d35f  mov al, byte ptr [esi + 0x3c] 
0055d362  mov cl, byte ptr [ebp - 0x128] 
0055d368  cmp al, cl 
0055d36a  mov eax, dword ptr [0x5e136c] 
0055d36f  ja 0x55d581 
0055d375  test eax, eax 
0055d377  jne 0x55d389 
0055d379  push 0x5e136c 
0055d37e  push 0x40c8e8 
0055d383  call dword ptr [0x5ea460] __vbaNew2
0055d389  mov edx, dword ptr [0x5e136c] 
0055d38f  xor eax, eax 
0055d391  mov ax, word ptr [0x5e0088] 
0055d397  push 0x40c93c 
0055d39c  mov dword ptr [ebp - 0xfc], edx 
0055d3a2  push eax 
0055d3a3  call dword ptr [0x5ea2b8] __vbaStrI2
0055d3a9  mov ebx, dword ptr [0x5ea4e8] 
0055d3af  mov edx, eax 
0055d3b1  lea ecx, [ebp - 0x4c] 
0055d3b4  call ebx 
0055d3b6  push eax 
0055d3b7  call dword ptr [0x5ea318] __vbaStrCat
0055d3bd  mov edx, eax 
0055d3bf  lea ecx, [ebp - 0x50] 
0055d3c2  call ebx 
0055d3c4  push eax 
0055d3c5  push 0x40e534 
0055d3ca  call dword ptr [0x5ea318] __vbaStrCat
0055d3d0  mov edx, eax 
0055d3d2  lea ecx, [ebp - 0x54] 
0055d3d5  call ebx 
0055d3d7  xor ecx, ecx 
0055d3d9  mov cl, byte ptr [esi + 0x3c] 
0055d3dc  push eax 
0055d3dd  push ecx 
0055d3de  call dword ptr [0x5ea410] __vbaStrUI1
0055d3e4  mov edx, eax 
0055d3e6  lea ecx, [ebp - 0x58] 
0055d3e9  call ebx 
0055d3eb  push eax 
0055d3ec  call dword ptr [0x5ea318] __vbaStrCat
0055d3f2  mov edx, dword ptr [ebp - 0xfc] 
0055d3f8  mov dword ptr [ebp - 0x78], eax 
0055d3fb  lea eax, [ebp - 0x5c] 
0055d3fe  push eax 
0055d3ff  lea ecx, [ebp - 0x34] 
0055d402  mov dword ptr [ebp - 0x80], 8 
0055d409  mov ebx, dword ptr [edx] 
0055d40b  push ecx 
0055d40c  call dword ptr [0x5ea450] __vbaI2Var
0055d412  mov ecx, dword ptr [ebp - 0x7c] 
0055d415  mov dword ptr [ebp - 0x418], ebx 
0055d41b  mov ebx, dword ptr [ebp - 0xfc] 
0055d421  push eax 
0055d422  mov eax, dword ptr [ebp - 0x80] 
0055d425  sub esp, 0x10 
0055d428  mov edx, esp 
0055d42a  mov dword ptr [edx], eax 
0055d42c  mov eax, dword ptr [ebp - 0x78] 
0055d42f  mov dword ptr [edx + 4], ecx 
0055d432  mov ecx, dword ptr [ebp - 0x74] 
0055d435  mov dword ptr [edx + 8], eax 
0055d438  mov dword ptr [edx + 0xc], ecx 
0055d43b  mov edx, dword ptr [ebp - 0x418] 
0055d441  push ebx 
0055d442  call dword ptr [edx + 0x34] 
0055d445  test eax, eax 
0055d447  jge 0x55d458 
0055d449  push 0x34 
0055d44b  push 0x40c8d8 
0055d450  push ebx 
0055d451  push eax 
0055d452  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d458  mov eax, dword ptr [esi] 
0055d45a  push 0x40c928 
0055d45f  push 0 
0055d461  push 4 
0055d463  push esi 
0055d464  call dword ptr [eax + 0x3c8] 
0055d46a  push eax 
0055d46b  lea ecx, [ebp - 0x60] 
0055d46e  push ecx 
0055d46f  call edi 
0055d471  push eax 
0055d472  lea edx, [ebp - 0x90] 
0055d478  push edx 
0055d479  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055d47f  add esp, 0x10 
0055d482  push eax 
0055d483  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055d489  push eax 
0055d48a  lea eax, [ebp - 0x64] 
0055d48d  push eax 
0055d48e  call edi 
0055d490  mov ebx, eax 
0055d492  mov eax, dword ptr [ebp - 0x5c] 
0055d495  mov dword ptr [ebp - 0xa8], eax 
0055d49b  lea eax, [esi + 0x3c] 
0055d49e  mov dword ptr [ebp - 0xc8], eax 
0055d4a4  lea edx, [ebp - 0x68] 
0055d4a7  push edx 
0055d4a8  lea eax, [ebp - 0xb0] 
0055d4ae  push eax 
0055d4af  lea edx, [ebp - 0xa0] 
0055d4b5  push edx 
0055d4b6  lea eax, [ebp - 0xd0] 
0055d4bc  push eax 
0055d4bd  mov dword ptr [ebp - 0x5c], 0 
0055d4c4  mov dword ptr [ebp - 0xb0], 9 
0055d4ce  mov dword ptr [ebp - 0x98], 0x80020004 
0055d4d8  mov dword ptr [ebp - 0xa0], 0xa 
0055d4e2  mov dword ptr [ebp - 0xd0], 0x4011 
0055d4ec  mov ecx, dword ptr [ebx] 
0055d4ee  push ebx 
0055d4ef  call dword ptr [ecx + 0x2c] 
0055d4f2  test eax, eax 
0055d4f4  jge 0x55d505 
0055d4f6  push 0x2c 
0055d4f8  push 0x40c928 
0055d4fd  push ebx 
0055d4fe  push eax 
0055d4ff  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d505  mov eax, dword ptr [ebp - 0x68] 
0055d508  push eax 
0055d509  lea ecx, [ebp - 0x48] 
0055d50c  push ecx 
0055d50d  mov dword ptr [ebp - 0x68], 0 
0055d514  call dword ptr [0x5ea478] __vbaVarSetObj
0055d51a  lea edx, [ebp - 0x58] 
0055d51d  push edx 
0055d51e  lea eax, [ebp - 0x54] 
0055d521  push eax 
0055d522  lea ecx, [ebp - 0x50] 
0055d525  push ecx 
0055d526  lea edx, [ebp - 0x4c] 
0055d529  push edx 
0055d52a  push 4 
0055d52c  call dword ptr [0x5ea484] __vbaFreeStrList
0055d532  add esp, 0x14 
0055d535  lea eax, [ebp - 0x64] 
0055d538  push eax 
0055d539  lea ecx, [ebp - 0x60] 
0055d53c  push ecx 
0055d53d  push 2 
0055d53f  call dword ptr [0x5ea300] __vbaFreeObjList
0055d545  add esp, 0xc 
0055d548  lea edx, [ebp - 0xb0] 
0055d54e  push edx 
0055d54f  lea eax, [ebp - 0xa0] 
0055d555  push eax 
0055d556  lea ecx, [ebp - 0x90] 
0055d55c  push ecx 
0055d55d  lea edx, [ebp - 0x80] 
0055d560  push edx 
0055d561  push 4 
0055d563  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055d569  mov cl, byte ptr [esi + 0x3c] 
0055d56c  mov al, 1 
0055d56e  add esp, 0x14 
0055d571  add cl, al 
0055d573  jb 0x563e87 
0055d579  mov byte ptr [esi + 0x3c], cl 
0055d57c  jmp 0x55d35f 
0055d581  test eax, eax 
0055d583  jne 0x55d595 
0055d585  push 0x5e136c 
0055d58a  push 0x40c8e8 
0055d58f  call dword ptr [0x5ea460] __vbaNew2
0055d595  mov ebx, dword ptr [0x5e136c] 
0055d59b  xor edx, edx 
0055d59d  mov dx, word ptr [0x5e0088] 
0055d5a4  push 0x40e3e0 
0055d5a9  mov dword ptr [ebp - 0xfc], ebx 
0055d5af  push edx 
0055d5b0  call dword ptr [0x5ea2b8] __vbaStrI2
0055d5b6  mov edx, eax 
0055d5b8  lea ecx, [ebp - 0x4c] 
0055d5bb  call dword ptr [0x5ea4e8] __vbaStrMove
0055d5c1  push eax 
0055d5c2  call dword ptr [0x5ea318] __vbaStrCat
0055d5c8  mov edx, eax 
0055d5ca  lea ecx, [ebp - 0x50] 
0055d5cd  call dword ptr [0x5ea4e8] __vbaStrMove
0055d5d3  push eax 
0055d5d4  push 0x40e55c 
0055d5d9  call dword ptr [0x5ea318] __vbaStrCat
0055d5df  mov dword ptr [ebp - 0x78], eax 
0055d5e2  lea eax, [ebp - 0x5c] 
0055d5e5  push eax 
0055d5e6  lea ecx, [ebp - 0x34] 
0055d5e9  mov dword ptr [ebp - 0x80], 8 
0055d5f0  mov ebx, dword ptr [ebx] 
0055d5f2  push ecx 
0055d5f3  call dword ptr [0x5ea450] __vbaI2Var
0055d5f9  mov ecx, dword ptr [ebp - 0x7c] 
0055d5fc  mov dword ptr [ebp - 0x41c], ebx 
0055d602  mov ebx, dword ptr [ebp - 0xfc] 
0055d608  push eax 
0055d609  mov eax, dword ptr [ebp - 0x80] 
0055d60c  sub esp, 0x10 
0055d60f  mov edx, esp 
0055d611  mov dword ptr [edx], eax 
0055d613  mov eax, dword ptr [ebp - 0x78] 
0055d616  mov dword ptr [edx + 4], ecx 
0055d619  mov ecx, dword ptr [ebp - 0x74] 
0055d61c  mov dword ptr [edx + 8], eax 
0055d61f  mov dword ptr [edx + 0xc], ecx 
0055d622  mov edx, dword ptr [ebp - 0x41c] 
0055d628  push ebx 
0055d629  call dword ptr [edx + 0x34] 
0055d62c  test eax, eax 
0055d62e  jge 0x55d63f 
0055d630  push 0x34 
0055d632  push 0x40c8d8 
0055d637  push ebx 
0055d638  push eax 
0055d639  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d63f  mov eax, dword ptr [esi] 
0055d641  push 0x40c928 
0055d646  push 0 
0055d648  push 4 
0055d64a  push esi 
0055d64b  call dword ptr [eax + 0x3c8] 
0055d651  push eax 
0055d652  lea ecx, [ebp - 0x60] 
0055d655  push ecx 
0055d656  call edi 
0055d658  push eax 
0055d659  lea edx, [ebp - 0x90] 
0055d65f  push edx 
0055d660  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055d666  add esp, 0x10 
0055d669  push eax 
0055d66a  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055d670  push eax 
0055d671  lea eax, [ebp - 0x64] 
0055d674  push eax 
0055d675  call edi 
0055d677  mov ebx, eax 
0055d679  mov eax, dword ptr [ebp - 0x5c] 
0055d67c  mov dword ptr [ebp - 0xb8], eax 
0055d682  lea edx, [ebp - 0x68] 
0055d685  push edx 
0055d686  lea eax, [ebp - 0xc0] 
0055d68c  push eax 
0055d68d  lea edx, [ebp - 0xb0] 
0055d693  push edx 
0055d694  lea eax, [ebp - 0xa0] 
0055d69a  push eax 
0055d69b  mov dword ptr [ebp - 0x5c], 0 
0055d6a2  mov dword ptr [ebp - 0xc0], 9 
0055d6ac  mov dword ptr [ebp - 0xa8], 0x80020004 
0055d6b6  mov dword ptr [ebp - 0xb0], 0xa 
0055d6c0  mov dword ptr [ebp - 0x98], 7 
0055d6ca  mov dword ptr [ebp - 0xa0], 2 
0055d6d4  mov ecx, dword ptr [ebx] 
0055d6d6  push ebx 
0055d6d7  call dword ptr [ecx + 0x2c] 
0055d6da  test eax, eax 
0055d6dc  jge 0x55d6ed 
0055d6de  push 0x2c 
0055d6e0  push 0x40c928 
0055d6e5  push ebx 
0055d6e6  push eax 
0055d6e7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d6ed  mov eax, dword ptr [ebp - 0x68] 
0055d6f0  push eax 
0055d6f1  lea ecx, [ebp - 0x48] 
0055d6f4  push ecx 
0055d6f5  mov dword ptr [ebp - 0x68], 0 
0055d6fc  call dword ptr [0x5ea478] __vbaVarSetObj
0055d702  lea edx, [ebp - 0x50] 
0055d705  push edx 
0055d706  lea eax, [ebp - 0x4c] 
0055d709  push eax 
0055d70a  push 2 
0055d70c  call dword ptr [0x5ea484] __vbaFreeStrList
0055d712  add esp, 0xc 
0055d715  lea ecx, [ebp - 0x64] 
0055d718  push ecx 
0055d719  lea edx, [ebp - 0x60] 
0055d71c  push edx 
0055d71d  push 2 
0055d71f  call dword ptr [0x5ea300] __vbaFreeObjList
0055d725  add esp, 0xc 
0055d728  lea eax, [ebp - 0xc0] 
0055d72e  push eax 
0055d72f  lea ecx, [ebp - 0xb0] 
0055d735  push ecx 
0055d736  lea edx, [ebp - 0xa0] 
0055d73c  push edx 
0055d73d  lea eax, [ebp - 0x90] 
0055d743  push eax 
0055d744  lea ecx, [ebp - 0x80] 
0055d747  push ecx 
0055d748  push 5 
0055d74a  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055d750  mov eax, dword ptr [0x5e136c] 
0055d755  add esp, 0x18 
0055d758  test eax, eax 
0055d75a  jne 0x55d76c 
0055d75c  push 0x5e136c 
0055d761  push 0x40c8e8 
0055d766  call dword ptr [0x5ea460] __vbaNew2
0055d76c  mov ebx, dword ptr [0x5e136c] 
0055d772  xor edx, edx 
0055d774  mov dx, word ptr [0x5e0088] 
0055d77b  push 0x40e3e0 
0055d780  mov dword ptr [ebp - 0xfc], ebx 
0055d786  push edx 
0055d787  call dword ptr [0x5ea2b8] __vbaStrI2
0055d78d  mov edx, eax 
0055d78f  lea ecx, [ebp - 0x4c] 
0055d792  call dword ptr [0x5ea4e8] __vbaStrMove
0055d798  push eax 
0055d799  call dword ptr [0x5ea318] __vbaStrCat
0055d79f  mov edx, eax 
0055d7a1  lea ecx, [ebp - 0x50] 
0055d7a4  call dword ptr [0x5ea4e8] __vbaStrMove
0055d7aa  push eax 
0055d7ab  push 0x40e578 
0055d7b0  call dword ptr [0x5ea318] __vbaStrCat
0055d7b6  mov dword ptr [ebp - 0x78], eax 
0055d7b9  lea eax, [ebp - 0x5c] 
0055d7bc  push eax 
0055d7bd  lea ecx, [ebp - 0x34] 
0055d7c0  mov dword ptr [ebp - 0x80], 8 
0055d7c7  mov ebx, dword ptr [ebx] 
0055d7c9  push ecx 
0055d7ca  call dword ptr [0x5ea450] __vbaI2Var
0055d7d0  mov ecx, dword ptr [ebp - 0x7c] 
0055d7d3  mov dword ptr [ebp - 0x420], ebx 
0055d7d9  mov ebx, dword ptr [ebp - 0xfc] 
0055d7df  push eax 
0055d7e0  mov eax, dword ptr [ebp - 0x80] 
0055d7e3  sub esp, 0x10 
0055d7e6  mov edx, esp 
0055d7e8  mov dword ptr [edx], eax 
0055d7ea  mov eax, dword ptr [ebp - 0x78] 
0055d7ed  mov dword ptr [edx + 4], ecx 
0055d7f0  mov ecx, dword ptr [ebp - 0x74] 
0055d7f3  mov dword ptr [edx + 8], eax 
0055d7f6  mov dword ptr [edx + 0xc], ecx 
0055d7f9  mov edx, dword ptr [ebp - 0x420] 
0055d7ff  push ebx 
0055d800  call dword ptr [edx + 0x34] 
0055d803  test eax, eax 
0055d805  jge 0x55d816 
0055d807  push 0x34 
0055d809  push 0x40c8d8 
0055d80e  push ebx 
0055d80f  push eax 
0055d810  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d816  mov eax, dword ptr [esi] 
0055d818  push 0x40c928 
0055d81d  push 0 
0055d81f  push 4 
0055d821  push esi 
0055d822  call dword ptr [eax + 0x3c8] 
0055d828  push eax 
0055d829  lea ecx, [ebp - 0x60] 
0055d82c  push ecx 
0055d82d  call edi 
0055d82f  push eax 
0055d830  lea edx, [ebp - 0x90] 
0055d836  push edx 
0055d837  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055d83d  add esp, 0x10 
0055d840  push eax 
0055d841  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055d847  push eax 
0055d848  lea eax, [ebp - 0x64] 
0055d84b  push eax 
0055d84c  call edi 
0055d84e  mov ebx, eax 
0055d850  mov eax, dword ptr [ebp - 0x5c] 
0055d853  mov dword ptr [ebp - 0xb8], eax 
0055d859  lea edx, [ebp - 0x68] 
0055d85c  push edx 
0055d85d  lea eax, [ebp - 0xc0] 
0055d863  push eax 
0055d864  lea edx, [ebp - 0xb0] 
0055d86a  push edx 
0055d86b  lea eax, [ebp - 0xa0] 
0055d871  push eax 
0055d872  mov dword ptr [ebp - 0x5c], 0 
0055d879  mov dword ptr [ebp - 0xc0], 9 
0055d883  mov dword ptr [ebp - 0xa8], 0x80020004 
0055d88d  mov dword ptr [ebp - 0xb0], 0xa 
0055d897  mov dword ptr [ebp - 0x98], 8 
0055d8a1  mov dword ptr [ebp - 0xa0], 2 
0055d8ab  mov ecx, dword ptr [ebx] 
0055d8ad  push ebx 
0055d8ae  call dword ptr [ecx + 0x2c] 
0055d8b1  test eax, eax 
0055d8b3  jge 0x55d8c4 
0055d8b5  push 0x2c 
0055d8b7  push 0x40c928 
0055d8bc  push ebx 
0055d8bd  push eax 
0055d8be  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d8c4  mov eax, dword ptr [ebp - 0x68] 
0055d8c7  push eax 
0055d8c8  lea ecx, [ebp - 0x48] 
0055d8cb  push ecx 
0055d8cc  mov dword ptr [ebp - 0x68], 0 
0055d8d3  call dword ptr [0x5ea478] __vbaVarSetObj
0055d8d9  lea edx, [ebp - 0x50] 
0055d8dc  push edx 
0055d8dd  lea eax, [ebp - 0x4c] 
0055d8e0  push eax 
0055d8e1  push 2 
0055d8e3  call dword ptr [0x5ea484] __vbaFreeStrList
0055d8e9  add esp, 0xc 
0055d8ec  lea ecx, [ebp - 0x64] 
0055d8ef  push ecx 
0055d8f0  lea edx, [ebp - 0x60] 
0055d8f3  push edx 
0055d8f4  push 2 
0055d8f6  call dword ptr [0x5ea300] __vbaFreeObjList
0055d8fc  add esp, 0xc 
0055d8ff  lea eax, [ebp - 0xc0] 
0055d905  push eax 
0055d906  lea ecx, [ebp - 0xb0] 
0055d90c  push ecx 
0055d90d  lea edx, [ebp - 0xa0] 
0055d913  push edx 
0055d914  lea eax, [ebp - 0x90] 
0055d91a  push eax 
0055d91b  lea ecx, [ebp - 0x80] 
0055d91e  push ecx 
0055d91f  push 5 
0055d921  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055d927  mov eax, dword ptr [0x5e136c] 
0055d92c  add esp, 0x18 
0055d92f  test eax, eax 
0055d931  jne 0x55d943 
0055d933  push 0x5e136c 
0055d938  push 0x40c8e8 
0055d93d  call dword ptr [0x5ea460] __vbaNew2
0055d943  mov ebx, dword ptr [0x5e136c] 
0055d949  xor edx, edx 
0055d94b  mov dx, word ptr [0x5e0088] 
0055d952  push 0x40e428 
0055d957  mov dword ptr [ebp - 0xfc], ebx 
0055d95d  push edx 
0055d95e  call dword ptr [0x5ea2b8] __vbaStrI2
0055d964  mov edx, eax 
0055d966  lea ecx, [ebp - 0x4c] 
0055d969  call dword ptr [0x5ea4e8] __vbaStrMove
0055d96f  push eax 
0055d970  call dword ptr [0x5ea318] __vbaStrCat
0055d976  mov edx, eax 
0055d978  lea ecx, [ebp - 0x50] 
0055d97b  call dword ptr [0x5ea4e8] __vbaStrMove
0055d981  push eax 
0055d982  push 0x40e594 
0055d987  call dword ptr [0x5ea318] __vbaStrCat
0055d98d  mov dword ptr [ebp - 0x78], eax 
0055d990  lea eax, [ebp - 0x5c] 
0055d993  push eax 
0055d994  lea ecx, [ebp - 0x34] 
0055d997  mov dword ptr [ebp - 0x80], 8 
0055d99e  mov ebx, dword ptr [ebx] 
0055d9a0  push ecx 
0055d9a1  call dword ptr [0x5ea450] __vbaI2Var
0055d9a7  mov ecx, dword ptr [ebp - 0x7c] 
0055d9aa  mov dword ptr [ebp - 0x424], ebx 
0055d9b0  mov ebx, dword ptr [ebp - 0xfc] 
0055d9b6  push eax 
0055d9b7  mov eax, dword ptr [ebp - 0x80] 
0055d9ba  sub esp, 0x10 
0055d9bd  mov edx, esp 
0055d9bf  mov dword ptr [edx], eax 
0055d9c1  mov eax, dword ptr [ebp - 0x78] 
0055d9c4  mov dword ptr [edx + 4], ecx 
0055d9c7  mov ecx, dword ptr [ebp - 0x74] 
0055d9ca  mov dword ptr [edx + 8], eax 
0055d9cd  mov dword ptr [edx + 0xc], ecx 
0055d9d0  mov edx, dword ptr [ebp - 0x424] 
0055d9d6  push ebx 
0055d9d7  call dword ptr [edx + 0x34] 
0055d9da  test eax, eax 
0055d9dc  jge 0x55d9ed 
0055d9de  push 0x34 
0055d9e0  push 0x40c8d8 
0055d9e5  push ebx 
0055d9e6  push eax 
0055d9e7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055d9ed  mov eax, dword ptr [esi] 
0055d9ef  push 0x40c928 
0055d9f4  push 0 
0055d9f6  push 4 
0055d9f8  push esi 
0055d9f9  call dword ptr [eax + 0x3c8] 
0055d9ff  push eax 
0055da00  lea ecx, [ebp - 0x60] 
0055da03  push ecx 
0055da04  call edi 
0055da06  push eax 
0055da07  lea edx, [ebp - 0x90] 
0055da0d  push edx 
0055da0e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055da14  add esp, 0x10 
0055da17  push eax 
0055da18  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055da1e  push eax 
0055da1f  lea eax, [ebp - 0x64] 
0055da22  push eax 
0055da23  call edi 
0055da25  mov ebx, eax 
0055da27  mov eax, dword ptr [ebp - 0x5c] 
0055da2a  mov dword ptr [ebp - 0xb8], eax 
0055da30  mov eax, 9 
0055da35  mov dword ptr [ebp - 0xc0], eax 
0055da3b  mov dword ptr [ebp - 0x98], eax 
0055da41  lea edx, [ebp - 0x68] 
0055da44  push edx 
0055da45  lea eax, [ebp - 0xc0] 
0055da4b  push eax 
0055da4c  lea edx, [ebp - 0xb0] 
0055da52  push edx 
0055da53  lea eax, [ebp - 0xa0] 
0055da59  push eax 
0055da5a  mov dword ptr [ebp - 0x5c], 0 
0055da61  mov dword ptr [ebp - 0xa8], 0x80020004 
0055da6b  mov dword ptr [ebp - 0xb0], 0xa 
0055da75  mov dword ptr [ebp - 0xa0], 2 
0055da7f  mov ecx, dword ptr [ebx] 
0055da81  push ebx 
0055da82  call dword ptr [ecx + 0x2c] 
0055da85  test eax, eax 
0055da87  jge 0x55da98 
0055da89  push 0x2c 
0055da8b  push 0x40c928 
0055da90  push ebx 
0055da91  push eax 
0055da92  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055da98  mov eax, dword ptr [ebp - 0x68] 
0055da9b  push eax 
0055da9c  lea ecx, [ebp - 0x48] 
0055da9f  push ecx 
0055daa0  mov dword ptr [ebp - 0x68], 0 
0055daa7  call dword ptr [0x5ea478] __vbaVarSetObj
0055daad  lea edx, [ebp - 0x50] 
0055dab0  push edx 
0055dab1  lea eax, [ebp - 0x4c] 
0055dab4  push eax 
0055dab5  push 2 
0055dab7  call dword ptr [0x5ea484] __vbaFreeStrList
0055dabd  add esp, 0xc 
0055dac0  lea ecx, [ebp - 0x64] 
0055dac3  push ecx 
0055dac4  lea edx, [ebp - 0x60] 
0055dac7  push edx 
0055dac8  push 2 
0055daca  call dword ptr [0x5ea300] __vbaFreeObjList
0055dad0  add esp, 0xc 
0055dad3  lea eax, [ebp - 0xc0] 
0055dad9  push eax 
0055dada  lea ecx, [ebp - 0xb0] 
0055dae0  push ecx 
0055dae1  lea edx, [ebp - 0xa0] 
0055dae7  push edx 
0055dae8  lea eax, [ebp - 0x90] 
0055daee  push eax 
0055daef  lea ecx, [ebp - 0x80] 
0055daf2  push ecx 
0055daf3  push 5 
0055daf5  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055dafb  mov ebx, dword ptr [0x5ea3fc] 
0055db01  add esp, 0x18 
0055db04  mov ecx, 5 
0055db09  call ebx 
0055db0b  mov ecx, 1 
0055db10  mov byte ptr [ebp - 0x130], al 
0055db16  call ebx 
0055db18  mov byte ptr [esi + 0x3c], al 
0055db1b  mov al, byte ptr [esi + 0x3c] 
0055db1e  mov dl, byte ptr [ebp - 0x130] 
0055db24  cmp al, dl 
0055db26  mov eax, dword ptr [0x5e136c] 
0055db2b  ja 0x55dd3d 
0055db31  test eax, eax 
0055db33  jne 0x55db45 
0055db35  push 0x5e136c 
0055db3a  push 0x40c8e8 
0055db3f  call dword ptr [0x5ea460] __vbaNew2
0055db45  mov eax, dword ptr [0x5e136c] 
0055db4a  xor ecx, ecx 
0055db4c  mov cx, word ptr [0x5e0088] 
0055db53  push 0x40c93c 
0055db58  mov dword ptr [ebp - 0xfc], eax 
0055db5e  push ecx 
0055db5f  call dword ptr [0x5ea2b8] __vbaStrI2
0055db65  mov ebx, dword ptr [0x5ea4e8] 
0055db6b  mov edx, eax 
0055db6d  lea ecx, [ebp - 0x4c] 
0055db70  call ebx 
0055db72  push eax 
0055db73  call dword ptr [0x5ea318] __vbaStrCat
0055db79  mov edx, eax 
0055db7b  lea ecx, [ebp - 0x50] 
0055db7e  call ebx 
0055db80  push eax 
0055db81  push 0x40e5a8 
0055db86  call dword ptr [0x5ea318] __vbaStrCat
0055db8c  mov edx, eax 
0055db8e  lea ecx, [ebp - 0x54] 
0055db91  call ebx 
0055db93  xor edx, edx 
0055db95  mov dl, byte ptr [esi + 0x3c] 
0055db98  push eax 
0055db99  push edx 
0055db9a  call dword ptr [0x5ea410] __vbaStrUI1
0055dba0  mov edx, eax 
0055dba2  lea ecx, [ebp - 0x58] 
0055dba5  call ebx 
0055dba7  push eax 
0055dba8  call dword ptr [0x5ea318] __vbaStrCat
0055dbae  lea ecx, [ebp - 0x5c] 
0055dbb1  mov dword ptr [ebp - 0x78], eax 
0055dbb4  mov eax, dword ptr [ebp - 0xfc] 
0055dbba  push ecx 
0055dbbb  lea edx, [ebp - 0x34] 
0055dbbe  mov dword ptr [ebp - 0x80], 8 
0055dbc5  mov ebx, dword ptr [eax] 
0055dbc7  push edx 
0055dbc8  call dword ptr [0x5ea450] __vbaI2Var
0055dbce  mov ecx, dword ptr [ebp - 0x80] 
0055dbd1  mov edx, dword ptr [ebp - 0x7c] 
0055dbd4  mov dword ptr [ebp - 0x428], ebx 
0055dbda  mov ebx, dword ptr [ebp - 0xfc] 
0055dbe0  push eax 
0055dbe1  sub esp, 0x10 
0055dbe4  mov eax, esp 
0055dbe6  mov dword ptr [eax], ecx 
0055dbe8  mov ecx, dword ptr [ebp - 0x78] 
0055dbeb  mov dword ptr [eax + 4], edx 
0055dbee  mov edx, dword ptr [ebp - 0x74] 
0055dbf1  mov dword ptr [eax + 8], ecx 
0055dbf4  mov dword ptr [eax + 0xc], edx 
0055dbf7  mov eax, dword ptr [ebp - 0x428] 
0055dbfd  push ebx 
0055dbfe  call dword ptr [eax + 0x34] 
0055dc01  test eax, eax 
0055dc03  jge 0x55dc14 
0055dc05  push 0x34 
0055dc07  push 0x40c8d8 
0055dc0c  push ebx 
0055dc0d  push eax 
0055dc0e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055dc14  mov ecx, dword ptr [esi] 
0055dc16  push 0x40c928 
0055dc1b  push 0 
0055dc1d  push 4 
0055dc1f  push esi 
0055dc20  call dword ptr [ecx + 0x3c0] 
0055dc26  push eax 
0055dc27  lea edx, [ebp - 0x60] 
0055dc2a  push edx 
0055dc2b  call edi 
0055dc2d  push eax 
0055dc2e  lea eax, [ebp - 0x90] 
0055dc34  push eax 
0055dc35  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055dc3b  add esp, 0x10 
0055dc3e  push eax 
0055dc3f  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055dc45  push eax 
0055dc46  lea ecx, [ebp - 0x64] 
0055dc49  push ecx 
0055dc4a  call edi 
0055dc4c  mov ebx, eax 
0055dc4e  mov eax, dword ptr [ebp - 0x5c] 
0055dc51  mov dword ptr [ebp - 0xa8], eax 
0055dc57  lea eax, [esi + 0x3c] 
0055dc5a  mov dword ptr [ebp - 0xc8], eax 
0055dc60  lea eax, [ebp - 0x68] 
0055dc63  push eax 
0055dc64  lea ecx, [ebp - 0xb0] 
0055dc6a  push ecx 
0055dc6b  lea eax, [ebp - 0xa0] 
0055dc71  push eax 
0055dc72  lea ecx, [ebp - 0xd0] 
0055dc78  push ecx 
0055dc79  mov dword ptr [ebp - 0x5c], 0 
0055dc80  mov dword ptr [ebp - 0xb0], 9 
0055dc8a  mov dword ptr [ebp - 0x98], 0x80020004 
0055dc94  mov dword ptr [ebp - 0xa0], 0xa 
0055dc9e  mov dword ptr [ebp - 0xd0], 0x4011 
0055dca8  mov edx, dword ptr [ebx] 
0055dcaa  push ebx 
0055dcab  call dword ptr [edx + 0x2c] 
0055dcae  test eax, eax 
0055dcb0  jge 0x55dcc1 
0055dcb2  push 0x2c 
0055dcb4  push 0x40c928 
0055dcb9  push ebx 
0055dcba  push eax 
0055dcbb  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055dcc1  mov eax, dword ptr [ebp - 0x68] 
0055dcc4  push eax 
0055dcc5  lea edx, [ebp - 0x48] 
0055dcc8  push edx 
0055dcc9  mov dword ptr [ebp - 0x68], 0 
0055dcd0  call dword ptr [0x5ea478] __vbaVarSetObj
0055dcd6  lea eax, [ebp - 0x58] 
0055dcd9  push eax 
0055dcda  lea ecx, [ebp - 0x54] 
0055dcdd  push ecx 
0055dcde  lea edx, [ebp - 0x50] 
0055dce1  push edx 
0055dce2  lea eax, [ebp - 0x4c] 
0055dce5  push eax 
0055dce6  push 4 
0055dce8  call dword ptr [0x5ea484] __vbaFreeStrList
0055dcee  add esp, 0x14 
0055dcf1  lea ecx, [ebp - 0x64] 
0055dcf4  push ecx 
0055dcf5  lea edx, [ebp - 0x60] 
0055dcf8  push edx 
0055dcf9  push 2 
0055dcfb  call dword ptr [0x5ea300] __vbaFreeObjList
0055dd01  add esp, 0xc 
0055dd04  lea eax, [ebp - 0xb0] 
0055dd0a  push eax 
0055dd0b  lea ecx, [ebp - 0xa0] 
0055dd11  push ecx 
0055dd12  lea edx, [ebp - 0x90] 
0055dd18  push edx 
0055dd19  lea eax, [ebp - 0x80] 
0055dd1c  push eax 
0055dd1d  push 4 
0055dd1f  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055dd25  mov cl, byte ptr [esi + 0x3c] 
0055dd28  mov al, 1 
0055dd2a  add esp, 0x14 
0055dd2d  add cl, al 
0055dd2f  jb 0x563e87 
0055dd35  mov byte ptr [esi + 0x3c], cl 
0055dd38  jmp 0x55db1b 
0055dd3d  test eax, eax 
0055dd3f  jne 0x55dd51 
0055dd41  push 0x5e136c 
0055dd46  push 0x40c8e8 
0055dd4b  call dword ptr [0x5ea460] __vbaNew2
0055dd51  mov ebx, dword ptr [0x5e136c] 
0055dd57  xor edx, edx 
0055dd59  mov dx, word ptr [0x5e0088] 
0055dd60  push 0x40e3e0 
0055dd65  mov dword ptr [ebp - 0xfc], ebx 
0055dd6b  push edx 
0055dd6c  call dword ptr [0x5ea2b8] __vbaStrI2
0055dd72  mov edx, eax 
0055dd74  lea ecx, [ebp - 0x4c] 
0055dd77  call dword ptr [0x5ea4e8] __vbaStrMove
0055dd7d  push eax 
0055dd7e  call dword ptr [0x5ea318] __vbaStrCat
0055dd84  mov edx, eax 
0055dd86  lea ecx, [ebp - 0x50] 
0055dd89  call dword ptr [0x5ea4e8] __vbaStrMove
0055dd8f  push eax 
0055dd90  push 0x40e5bc 
0055dd95  call dword ptr [0x5ea318] __vbaStrCat
0055dd9b  mov dword ptr [ebp - 0x78], eax 
0055dd9e  lea eax, [ebp - 0x5c] 
0055dda1  push eax 
0055dda2  lea ecx, [ebp - 0x34] 
0055dda5  mov dword ptr [ebp - 0x80], 8 
0055ddac  mov ebx, dword ptr [ebx] 
0055ddae  push ecx 
0055ddaf  call dword ptr [0x5ea450] __vbaI2Var
0055ddb5  mov ecx, dword ptr [ebp - 0x7c] 
0055ddb8  mov dword ptr [ebp - 0x42c], ebx 
0055ddbe  mov ebx, dword ptr [ebp - 0xfc] 
0055ddc4  push eax 
0055ddc5  mov eax, dword ptr [ebp - 0x80] 
0055ddc8  sub esp, 0x10 
0055ddcb  mov edx, esp 
0055ddcd  mov dword ptr [edx], eax 
0055ddcf  mov eax, dword ptr [ebp - 0x78] 
0055ddd2  mov dword ptr [edx + 4], ecx 
0055ddd5  mov ecx, dword ptr [ebp - 0x74] 
0055ddd8  mov dword ptr [edx + 8], eax 
0055dddb  mov dword ptr [edx + 0xc], ecx 
0055ddde  mov edx, dword ptr [ebp - 0x42c] 
0055dde4  push ebx 
0055dde5  call dword ptr [edx + 0x34] 
0055dde8  test eax, eax 
0055ddea  jge 0x55ddfb 
0055ddec  push 0x34 
0055ddee  push 0x40c8d8 
0055ddf3  push ebx 
0055ddf4  push eax 
0055ddf5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ddfb  mov eax, dword ptr [esi] 
0055ddfd  push 0x40c928 
0055de02  push 0 
0055de04  push 4 
0055de06  push esi 
0055de07  call dword ptr [eax + 0x3c0] 
0055de0d  push eax 
0055de0e  lea ecx, [ebp - 0x60] 
0055de11  push ecx 
0055de12  call edi 
0055de14  push eax 
0055de15  lea edx, [ebp - 0x90] 
0055de1b  push edx 
0055de1c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055de22  add esp, 0x10 
0055de25  push eax 
0055de26  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055de2c  push eax 
0055de2d  lea eax, [ebp - 0x64] 
0055de30  push eax 
0055de31  call edi 
0055de33  mov ebx, eax 
0055de35  mov eax, dword ptr [ebp - 0x5c] 
0055de38  mov dword ptr [ebp - 0xb8], eax 
0055de3e  lea edx, [ebp - 0x68] 
0055de41  push edx 
0055de42  lea eax, [ebp - 0xc0] 
0055de48  push eax 
0055de49  lea edx, [ebp - 0xb0] 
0055de4f  push edx 
0055de50  lea eax, [ebp - 0xa0] 
0055de56  push eax 
0055de57  mov dword ptr [ebp - 0x5c], 0 
0055de5e  mov dword ptr [ebp - 0xc0], 9 
0055de68  mov dword ptr [ebp - 0xa8], 0x80020004 
0055de72  mov dword ptr [ebp - 0xb0], 0xa 
0055de7c  mov dword ptr [ebp - 0x98], 6 
0055de86  mov dword ptr [ebp - 0xa0], 2 
0055de90  mov ecx, dword ptr [ebx] 
0055de92  push ebx 
0055de93  call dword ptr [ecx + 0x2c] 
0055de96  test eax, eax 
0055de98  jge 0x55dea9 
0055de9a  push 0x2c 
0055de9c  push 0x40c928 
0055dea1  push ebx 
0055dea2  push eax 
0055dea3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055dea9  mov eax, dword ptr [ebp - 0x68] 
0055deac  push eax 
0055dead  lea ecx, [ebp - 0x48] 
0055deb0  push ecx 
0055deb1  mov dword ptr [ebp - 0x68], 0 
0055deb8  call dword ptr [0x5ea478] __vbaVarSetObj
0055debe  lea edx, [ebp - 0x50] 
0055dec1  push edx 
0055dec2  lea eax, [ebp - 0x4c] 
0055dec5  push eax 
0055dec6  push 2 
0055dec8  call dword ptr [0x5ea484] __vbaFreeStrList
0055dece  add esp, 0xc 
0055ded1  lea ecx, [ebp - 0x64] 
0055ded4  push ecx 
0055ded5  lea edx, [ebp - 0x60] 
0055ded8  push edx 
0055ded9  push 2 
0055dedb  call dword ptr [0x5ea300] __vbaFreeObjList
0055dee1  add esp, 0xc 
0055dee4  lea eax, [ebp - 0xc0] 
0055deea  push eax 
0055deeb  lea ecx, [ebp - 0xb0] 
0055def1  push ecx 
0055def2  lea edx, [ebp - 0xa0] 
0055def8  push edx 
0055def9  lea eax, [ebp - 0x90] 
0055deff  push eax 
0055df00  lea ecx, [ebp - 0x80] 
0055df03  push ecx 
0055df04  push 5 
0055df06  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055df0c  mov eax, dword ptr [0x5e136c] 
0055df11  add esp, 0x18 
0055df14  test eax, eax 
0055df16  jne 0x55df28 
0055df18  push 0x5e136c 
0055df1d  push 0x40c8e8 
0055df22  call dword ptr [0x5ea460] __vbaNew2
0055df28  mov ebx, dword ptr [0x5e136c] 
0055df2e  xor edx, edx 
0055df30  mov dx, word ptr [0x5e0088] 
0055df37  push 0x40e3e0 
0055df3c  mov dword ptr [ebp - 0xfc], ebx 
0055df42  push edx 
0055df43  call dword ptr [0x5ea2b8] __vbaStrI2
0055df49  mov edx, eax 
0055df4b  lea ecx, [ebp - 0x4c] 
0055df4e  call dword ptr [0x5ea4e8] __vbaStrMove
0055df54  push eax 
0055df55  call dword ptr [0x5ea318] __vbaStrCat
0055df5b  mov edx, eax 
0055df5d  lea ecx, [ebp - 0x50] 
0055df60  call dword ptr [0x5ea4e8] __vbaStrMove
0055df66  push eax 
0055df67  push 0x40e5d4 
0055df6c  call dword ptr [0x5ea318] __vbaStrCat
0055df72  mov dword ptr [ebp - 0x78], eax 
0055df75  lea eax, [ebp - 0x5c] 
0055df78  push eax 
0055df79  lea ecx, [ebp - 0x34] 
0055df7c  mov dword ptr [ebp - 0x80], 8 
0055df83  mov ebx, dword ptr [ebx] 
0055df85  push ecx 
0055df86  call dword ptr [0x5ea450] __vbaI2Var
0055df8c  mov ecx, dword ptr [ebp - 0x7c] 
0055df8f  mov dword ptr [ebp - 0x430], ebx 
0055df95  mov ebx, dword ptr [ebp - 0xfc] 
0055df9b  push eax 
0055df9c  mov eax, dword ptr [ebp - 0x80] 
0055df9f  sub esp, 0x10 
0055dfa2  mov edx, esp 
0055dfa4  mov dword ptr [edx], eax 
0055dfa6  mov eax, dword ptr [ebp - 0x78] 
0055dfa9  mov dword ptr [edx + 4], ecx 
0055dfac  mov ecx, dword ptr [ebp - 0x74] 
0055dfaf  mov dword ptr [edx + 8], eax 
0055dfb2  mov dword ptr [edx + 0xc], ecx 
0055dfb5  mov edx, dword ptr [ebp - 0x430] 
0055dfbb  push ebx 
0055dfbc  call dword ptr [edx + 0x34] 
0055dfbf  test eax, eax 
0055dfc1  jge 0x55dfd2 
0055dfc3  push 0x34 
0055dfc5  push 0x40c8d8 
0055dfca  push ebx 
0055dfcb  push eax 
0055dfcc  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055dfd2  mov eax, dword ptr [esi] 
0055dfd4  push 0x40c928 
0055dfd9  push 0 
0055dfdb  push 4 
0055dfdd  push esi 
0055dfde  call dword ptr [eax + 0x3c0] 
0055dfe4  push eax 
0055dfe5  lea ecx, [ebp - 0x60] 
0055dfe8  push ecx 
0055dfe9  call edi 
0055dfeb  push eax 
0055dfec  lea edx, [ebp - 0x90] 
0055dff2  push edx 
0055dff3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055dff9  add esp, 0x10 
0055dffc  push eax 
0055dffd  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055e003  push eax 
0055e004  lea eax, [ebp - 0x64] 
0055e007  push eax 
0055e008  call edi 
0055e00a  mov ebx, eax 
0055e00c  mov eax, dword ptr [ebp - 0x5c] 
0055e00f  mov dword ptr [ebp - 0xb8], eax 
0055e015  lea edx, [ebp - 0x68] 
0055e018  push edx 
0055e019  lea eax, [ebp - 0xc0] 
0055e01f  push eax 
0055e020  lea edx, [ebp - 0xb0] 
0055e026  push edx 
0055e027  lea eax, [ebp - 0xa0] 
0055e02d  push eax 
0055e02e  mov dword ptr [ebp - 0x5c], 0 
0055e035  mov dword ptr [ebp - 0xc0], 9 
0055e03f  mov dword ptr [ebp - 0xa8], 0x80020004 
0055e049  mov dword ptr [ebp - 0xb0], 0xa 
0055e053  mov dword ptr [ebp - 0x98], 7 
0055e05d  mov dword ptr [ebp - 0xa0], 2 
0055e067  mov ecx, dword ptr [ebx] 
0055e069  push ebx 
0055e06a  call dword ptr [ecx + 0x2c] 
0055e06d  test eax, eax 
0055e06f  jge 0x55e080 
0055e071  push 0x2c 
0055e073  push 0x40c928 
0055e078  push ebx 
0055e079  push eax 
0055e07a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055e080  mov eax, dword ptr [ebp - 0x68] 
0055e083  push eax 
0055e084  lea ecx, [ebp - 0x48] 
0055e087  push ecx 
0055e088  mov dword ptr [ebp - 0x68], 0 
0055e08f  call dword ptr [0x5ea478] __vbaVarSetObj
0055e095  lea edx, [ebp - 0x50] 
0055e098  push edx 
0055e099  lea eax, [ebp - 0x4c] 
0055e09c  push eax 
0055e09d  push 2 
0055e09f  call dword ptr [0x5ea484] __vbaFreeStrList
0055e0a5  add esp, 0xc 
0055e0a8  lea ecx, [ebp - 0x64] 
0055e0ab  push ecx 
0055e0ac  lea edx, [ebp - 0x60] 
0055e0af  push edx 
0055e0b0  push 2 
0055e0b2  call dword ptr [0x5ea300] __vbaFreeObjList
0055e0b8  add esp, 0xc 
0055e0bb  lea eax, [ebp - 0xc0] 
0055e0c1  push eax 
0055e0c2  lea ecx, [ebp - 0xb0] 
0055e0c8  push ecx 
0055e0c9  lea edx, [ebp - 0xa0] 
0055e0cf  push edx 
0055e0d0  lea eax, [ebp - 0x90] 
0055e0d6  push eax 
0055e0d7  lea ecx, [ebp - 0x80] 
0055e0da  push ecx 
0055e0db  push 5 
0055e0dd  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055e0e3  mov eax, dword ptr [0x5e136c] 
0055e0e8  add esp, 0x18 
0055e0eb  test eax, eax 
0055e0ed  jne 0x55e0ff 
0055e0ef  push 0x5e136c 
0055e0f4  push 0x40c8e8 
0055e0f9  call dword ptr [0x5ea460] __vbaNew2
0055e0ff  mov ebx, dword ptr [0x5e136c] 
0055e105  xor edx, edx 
0055e107  mov dx, word ptr [0x5e0088] 
0055e10e  push 0x40e428 
0055e113  mov dword ptr [ebp - 0xfc], ebx 
0055e119  push edx 
0055e11a  call dword ptr [0x5ea2b8] __vbaStrI2
0055e120  mov edx, eax 
0055e122  lea ecx, [ebp - 0x4c] 
0055e125  call dword ptr [0x5ea4e8] __vbaStrMove
0055e12b  push eax 
0055e12c  call dword ptr [0x5ea318] __vbaStrCat
0055e132  mov edx, eax 
0055e134  lea ecx, [ebp - 0x50] 
0055e137  call dword ptr [0x5ea4e8] __vbaStrMove
0055e13d  push eax 
0055e13e  push 0x40e5ec 
0055e143  call dword ptr [0x5ea318] __vbaStrCat
0055e149  mov dword ptr [ebp - 0x78], eax 
0055e14c  lea eax, [ebp - 0x5c] 
0055e14f  push eax 
0055e150  lea ecx, [ebp - 0x34] 
0055e153  mov dword ptr [ebp - 0x80], 8 
0055e15a  mov ebx, dword ptr [ebx] 
0055e15c  push ecx 
0055e15d  call dword ptr [0x5ea450] __vbaI2Var
0055e163  mov ecx, dword ptr [ebp - 0x7c] 
0055e166  mov dword ptr [ebp - 0x434], ebx 
0055e16c  mov ebx, dword ptr [ebp - 0xfc] 
0055e172  push eax 
0055e173  mov eax, dword ptr [ebp - 0x80] 
0055e176  sub esp, 0x10 
0055e179  mov edx, esp 
0055e17b  mov dword ptr [edx], eax 
0055e17d  mov eax, dword ptr [ebp - 0x78] 
0055e180  mov dword ptr [edx + 4], ecx 
0055e183  mov ecx, dword ptr [ebp - 0x74] 
0055e186  mov dword ptr [edx + 8], eax 
0055e189  mov dword ptr [edx + 0xc], ecx 
0055e18c  mov edx, dword ptr [ebp - 0x434] 
0055e192  push ebx 
0055e193  call dword ptr [edx + 0x34] 
0055e196  test eax, eax 
0055e198  jge 0x55e1a9 
0055e19a  push 0x34 
0055e19c  push 0x40c8d8 
0055e1a1  push ebx 
0055e1a2  push eax 
0055e1a3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055e1a9  mov eax, dword ptr [esi] 
0055e1ab  push 0x40c928 
0055e1b0  push 0 
0055e1b2  push 4 
0055e1b4  push esi 
0055e1b5  call dword ptr [eax + 0x3c0] 
0055e1bb  push eax 
0055e1bc  lea ecx, [ebp - 0x60] 
0055e1bf  push ecx 
0055e1c0  call edi 
0055e1c2  push eax 
0055e1c3  lea edx, [ebp - 0x90] 
0055e1c9  push edx 
0055e1ca  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055e1d0  add esp, 0x10 
0055e1d3  push eax 
0055e1d4  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055e1da  push eax 
0055e1db  lea eax, [ebp - 0x64] 
0055e1de  push eax 
0055e1df  call edi 
0055e1e1  mov ebx, eax 
0055e1e3  mov eax, dword ptr [ebp - 0x5c] 
0055e1e6  mov dword ptr [ebp - 0xb8], eax 
0055e1ec  lea edx, [ebp - 0x68] 
0055e1ef  push edx 
0055e1f0  lea eax, [ebp - 0xc0] 
0055e1f6  push eax 
0055e1f7  lea edx, [ebp - 0xb0] 
0055e1fd  push edx 
0055e1fe  lea eax, [ebp - 0xa0] 
0055e204  push eax 
0055e205  mov dword ptr [ebp - 0x5c], 0 
0055e20c  mov dword ptr [ebp - 0xc0], 9 
0055e216  mov dword ptr [ebp - 0xa8], 0x80020004 
0055e220  mov dword ptr [ebp - 0xb0], 0xa 
0055e22a  mov dword ptr [ebp - 0x98], 8 
0055e234  mov dword ptr [ebp - 0xa0], 2 
0055e23e  mov ecx, dword ptr [ebx] 
0055e240  push ebx 
0055e241  call dword ptr [ecx + 0x2c] 
0055e244  test eax, eax 
0055e246  jge 0x55e257 
0055e248  push 0x2c 
0055e24a  push 0x40c928 
0055e24f  push ebx 
0055e250  push eax 
0055e251  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055e257  mov eax, dword ptr [ebp - 0x68] 
0055e25a  push eax 
0055e25b  lea ecx, [ebp - 0x48] 
0055e25e  push ecx 
0055e25f  mov dword ptr [ebp - 0x68], 0 
0055e266  call dword ptr [0x5ea478] __vbaVarSetObj
0055e26c  lea edx, [ebp - 0x50] 
0055e26f  push edx 
0055e270  lea eax, [ebp - 0x4c] 
0055e273  push eax 
0055e274  push 2 
0055e276  call dword ptr [0x5ea484] __vbaFreeStrList
0055e27c  add esp, 0xc 
0055e27f  lea ecx, [ebp - 0x64] 
0055e282  push ecx 
0055e283  lea edx, [ebp - 0x60] 
0055e286  push edx 
0055e287  push 2 
0055e289  call dword ptr [0x5ea300] __vbaFreeObjList
0055e28f  add esp, 0xc 
0055e292  lea eax, [ebp - 0xc0] 
0055e298  push eax 
0055e299  lea ecx, [ebp - 0xb0] 
0055e29f  push ecx 
0055e2a0  lea edx, [ebp - 0xa0] 
0055e2a6  push edx 
0055e2a7  lea eax, [ebp - 0x90] 
0055e2ad  push eax 
0055e2ae  lea ecx, [ebp - 0x80] 
0055e2b1  push ecx 
0055e2b2  push 5 
0055e2b4  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055e2ba  mov ebx, dword ptr [0x5ea3fc] 
0055e2c0  add esp, 0x18 
0055e2c3  mov ecx, 5 
0055e2c8  call ebx 
0055e2ca  mov ecx, 1 
0055e2cf  mov byte ptr [ebp - 0x138], al 
0055e2d5  call ebx 
0055e2d7  mov byte ptr [esi + 0x3c], al 
0055e2da  mov al, byte ptr [esi + 0x3c] 
0055e2dd  mov dl, byte ptr [ebp - 0x138] 
0055e2e3  cmp al, dl 
0055e2e5  mov eax, dword ptr [0x5e136c] 
0055e2ea  ja 0x55e4fc 
0055e2f0  test eax, eax 
0055e2f2  jne 0x55e304 
0055e2f4  push 0x5e136c 
0055e2f9  push 0x40c8e8 
0055e2fe  call dword ptr [0x5ea460] __vbaNew2
0055e304  mov eax, dword ptr [0x5e136c] 
0055e309  xor ecx, ecx 
0055e30b  mov cx, word ptr [0x5e0088] 
0055e312  push 0x40c93c 
0055e317  mov dword ptr [ebp - 0xfc], eax 
0055e31d  push ecx 
0055e31e  call dword ptr [0x5ea2b8] __vbaStrI2
0055e324  mov ebx, dword ptr [0x5ea4e8] 
0055e32a  mov edx, eax 
0055e32c  lea ecx, [ebp - 0x4c] 
0055e32f  call ebx 
0055e331  push eax 
0055e332  call dword ptr [0x5ea318] __vbaStrCat
0055e338  mov edx, eax 
0055e33a  lea ecx, [ebp - 0x50] 
0055e33d  call ebx 
0055e33f  push eax 
0055e340  push 0x40e600 
0055e345  call dword ptr [0x5ea318] __vbaStrCat
0055e34b  mov edx, eax 
0055e34d  lea ecx, [ebp - 0x54] 
0055e350  call ebx 
0055e352  xor edx, edx 
0055e354  mov dl, byte ptr [esi + 0x3c] 
0055e357  push eax 
0055e358  push edx 
0055e359  call dword ptr [0x5ea410] __vbaStrUI1
0055e35f  mov edx, eax 
0055e361  lea ecx, [ebp - 0x58] 
0055e364  call ebx 
0055e366  push eax 
0055e367  call dword ptr [0x5ea318] __vbaStrCat
0055e36d  lea ecx, [ebp - 0x5c] 
0055e370  mov dword ptr [ebp - 0x78], eax 
0055e373  mov eax, dword ptr [ebp - 0xfc] 
0055e379  push ecx 
0055e37a  lea edx, [ebp - 0x34] 
0055e37d  mov dword ptr [ebp - 0x80], 8 
0055e384  mov ebx, dword ptr [eax] 
0055e386  push edx 
0055e387  call dword ptr [0x5ea450] __vbaI2Var
0055e38d  mov ecx, dword ptr [ebp - 0x80] 
0055e390  mov edx, dword ptr [ebp - 0x7c] 
0055e393  mov dword ptr [ebp - 0x438], ebx 
0055e399  mov ebx, dword ptr [ebp - 0xfc] 
0055e39f  push eax 
0055e3a0  sub esp, 0x10 
0055e3a3  mov eax, esp 
0055e3a5  mov dword ptr [eax], ecx 
0055e3a7  mov ecx, dword ptr [ebp - 0x78] 
0055e3aa  mov dword ptr [eax + 4], edx 
0055e3ad  mov edx, dword ptr [ebp - 0x74] 
0055e3b0  mov dword ptr [eax + 8], ecx 
0055e3b3  mov dword ptr [eax + 0xc], edx 
0055e3b6  mov eax, dword ptr [ebp - 0x438] 
0055e3bc  push ebx 
0055e3bd  call dword ptr [eax + 0x34] 
0055e3c0  test eax, eax 
0055e3c2  jge 0x55e3d3 
0055e3c4  push 0x34 
0055e3c6  push 0x40c8d8 
0055e3cb  push ebx 
0055e3cc  push eax 
0055e3cd  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055e3d3  mov ecx, dword ptr [esi] 
0055e3d5  push 0x40c928 
0055e3da  push 0 
0055e3dc  push 4 
0055e3de  push esi 
0055e3df  call dword ptr [ecx + 0x3bc] 
0055e3e5  push eax 
0055e3e6  lea edx, [ebp - 0x60] 
0055e3e9  push edx 
0055e3ea  call edi 
0055e3ec  push eax 
0055e3ed  lea eax, [ebp - 0x90] 
0055e3f3  push eax 
0055e3f4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055e3fa  add esp, 0x10 
0055e3fd  push eax 
0055e3fe  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055e404  push eax 
0055e405  lea ecx, [ebp - 0x64] 
0055e408  push ecx 
0055e409  call edi 
0055e40b  mov ebx, eax 
0055e40d  mov eax, dword ptr [ebp - 0x5c] 
0055e410  mov dword ptr [ebp - 0xa8], eax 
0055e416  lea eax, [esi + 0x3c] 
0055e419  mov dword ptr [ebp - 0xc8], eax 
0055e41f  lea eax, [ebp - 0x68] 
0055e422  push eax 
0055e423  lea ecx, [ebp - 0xb0] 
0055e429  push ecx 
0055e42a  lea eax, [ebp - 0xa0] 
0055e430  push eax 
0055e431  lea ecx, [ebp - 0xd0] 
0055e437  push ecx 
0055e438  mov dword ptr [ebp - 0x5c], 0 
0055e43f  mov dword ptr [ebp - 0xb0], 9 
0055e449  mov dword ptr [ebp - 0x98], 0x80020004 
0055e453  mov dword ptr [ebp - 0xa0], 0xa 
0055e45d  mov dword ptr [ebp - 0xd0], 0x4011 
0055e467  mov edx, dword ptr [ebx] 
0055e469  push ebx 
0055e46a  call dword ptr [edx + 0x2c] 
0055e46d  test eax, eax 
0055e46f  jge 0x55e480 
0055e471  push 0x2c 
0055e473  push 0x40c928 
0055e478  push ebx 
0055e479  push eax 
0055e47a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055e480  mov eax, dword ptr [ebp - 0x68] 
0055e483  push eax 
0055e484  lea edx, [ebp - 0x48] 
0055e487  push edx 
0055e488  mov dword ptr [ebp - 0x68], 0 
0055e48f  call dword ptr [0x5ea478] __vbaVarSetObj
0055e495  lea eax, [ebp - 0x58] 
0055e498  push eax 
0055e499  lea ecx, [ebp - 0x54] 
0055e49c  push ecx 
0055e49d  lea edx, [ebp - 0x50] 
0055e4a0  push edx 
0055e4a1  lea eax, [ebp - 0x4c] 
0055e4a4  push eax 
0055e4a5  push 4 
0055e4a7  call dword ptr [0x5ea484] __vbaFreeStrList
0055e4ad  add esp, 0x14 
0055e4b0  lea ecx, [ebp - 0x64] 
0055e4b3  push ecx 
0055e4b4  lea edx, [ebp - 0x60] 
0055e4b7  push edx 
0055e4b8  push 2 
0055e4ba  call dword ptr [0x5ea300] __vbaFreeObjList
0055e4c0  add esp, 0xc 
0055e4c3  lea eax, [ebp - 0xb0] 
0055e4c9  push eax 
0055e4ca  lea ecx, [ebp - 0xa0] 
0055e4d0  push ecx 
0055e4d1  lea edx, [ebp - 0x90] 
0055e4d7  push edx 
0055e4d8  lea eax, [ebp - 0x80] 
0055e4db  push eax 
0055e4dc  push 4 
0055e4de  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055e4e4  mov cl, byte ptr [esi + 0x3c] 
0055e4e7  mov al, 1 
0055e4e9  add esp, 0x14 
0055e4ec  add cl, al 
0055e4ee  jb 0x563e87 
0055e4f4  mov byte ptr [esi + 0x3c], cl 
0055e4f7  jmp 0x55e2da 
0055e4fc  test eax, eax 
0055e4fe  jne 0x55e510 
0055e500  push 0x5e136c 
0055e505  push 0x40c8e8 
0055e50a  call dword ptr [0x5ea460] __vbaNew2
0055e510  mov ebx, dword ptr [0x5e136c] 
0055e516  xor edx, edx 
0055e518  mov dx, word ptr [0x5e0088] 
0055e51f  push 0x40e3e0 
0055e524  mov dword ptr [ebp - 0xfc], ebx 
0055e52a  push edx 
0055e52b  call dword ptr [0x5ea2b8] __vbaStrI2
0055e531  mov edx, eax 
0055e533  lea ecx, [ebp - 0x4c] 
0055e536  call dword ptr [0x5ea4e8] __vbaStrMove
0055e53c  push eax 
0055e53d  call dword ptr [0x5ea318] __vbaStrCat
0055e543  mov edx, eax 
0055e545  lea ecx, [ebp - 0x50] 
0055e548  call dword ptr [0x5ea4e8] __vbaStrMove
0055e54e  push eax 
0055e54f  push 0x40e614 
0055e554  call dword ptr [0x5ea318] __vbaStrCat
0055e55a  mov dword ptr [ebp - 0x78], eax 
0055e55d  lea eax, [ebp - 0x5c] 
0055e560  push eax 
0055e561  lea ecx, [ebp - 0x34] 
0055e564  mov dword ptr [ebp - 0x80], 8 
0055e56b  mov ebx, dword ptr [ebx] 
0055e56d  push ecx 
0055e56e  call dword ptr [0x5ea450] __vbaI2Var
0055e574  mov ecx, dword ptr [ebp - 0x7c] 
0055e577  mov dword ptr [ebp - 0x43c], ebx 
0055e57d  mov ebx, dword ptr [ebp - 0xfc] 
0055e583  push eax 
0055e584  mov eax, dword ptr [ebp - 0x80] 
0055e587  sub esp, 0x10 
0055e58a  mov edx, esp 
0055e58c  mov dword ptr [edx], eax 
0055e58e  mov eax, dword ptr [ebp - 0x78] 
0055e591  mov dword ptr [edx + 4], ecx 
0055e594  mov ecx, dword ptr [ebp - 0x74] 
0055e597  mov dword ptr [edx + 8], eax 
0055e59a  mov dword ptr [edx + 0xc], ecx 
0055e59d  mov edx, dword ptr [ebp - 0x43c] 
0055e5a3  push ebx 
0055e5a4  call dword ptr [edx + 0x34] 
0055e5a7  test eax, eax 
0055e5a9  jge 0x55e5ba 
0055e5ab  push 0x34 
0055e5ad  push 0x40c8d8 
0055e5b2  push ebx 
0055e5b3  push eax 
0055e5b4  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055e5ba  mov eax, dword ptr [esi] 
0055e5bc  push 0x40c928 
0055e5c1  push 0 
0055e5c3  push 4 
0055e5c5  push esi 
0055e5c6  call dword ptr [eax + 0x3bc] 
0055e5cc  push eax 
0055e5cd  lea ecx, [ebp - 0x60] 
0055e5d0  push ecx 
0055e5d1  call edi 
0055e5d3  push eax 
0055e5d4  lea edx, [ebp - 0x90] 
0055e5da  push edx 
0055e5db  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055e5e1  add esp, 0x10 
0055e5e4  push eax 
0055e5e5  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055e5eb  push eax 
0055e5ec  lea eax, [ebp - 0x64] 
0055e5ef  push eax 
0055e5f0  call edi 
0055e5f2  mov ebx, eax 
0055e5f4  mov eax, dword ptr [ebp - 0x5c] 
0055e5f7  mov dword ptr [ebp - 0xb8], eax 
0055e5fd  lea edx, [ebp - 0x68] 
0055e600  push edx 
0055e601  lea eax, [ebp - 0xc0] 
0055e607  push eax 
0055e608  lea edx, [ebp - 0xb0] 
0055e60e  push edx 
0055e60f  lea eax, [ebp - 0xa0] 
0055e615  push eax 
0055e616  mov dword ptr [ebp - 0x5c], 0 
0055e61d  mov dword ptr [ebp - 0xc0], 9 
0055e627  mov dword ptr [ebp - 0xa8], 0x80020004 
0055e631  mov dword ptr [ebp - 0xb0], 0xa 
0055e63b  mov dword ptr [ebp - 0x98], 6 
0055e645  mov dword ptr [ebp - 0xa0], 2 
0055e64f  mov ecx, dword ptr [ebx] 
0055e651  push ebx 
0055e652  call dword ptr [ecx + 0x2c] 
0055e655  test eax, eax 
0055e657  jge 0x55e668 
0055e659  push 0x2c 
0055e65b  push 0x40c928 
0055e660  push ebx 
0055e661  push eax 
0055e662  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055e668  mov eax, dword ptr [ebp - 0x68] 
0055e66b  push eax 
0055e66c  lea ecx, [ebp - 0x48] 
0055e66f  push ecx 
0055e670  mov dword ptr [ebp - 0x68], 0 
0055e677  call dword ptr [0x5ea478] __vbaVarSetObj
0055e67d  lea edx, [ebp - 0x50] 
0055e680  push edx 
0055e681  lea eax, [ebp - 0x4c] 
0055e684  push eax 
0055e685  push 2 
0055e687  call dword ptr [0x5ea484] __vbaFreeStrList
0055e68d  add esp, 0xc 
0055e690  lea ecx, [ebp - 0x64] 
0055e693  push ecx 
0055e694  lea edx, [ebp - 0x60] 
0055e697  push edx 
0055e698  push 2 
0055e69a  call dword ptr [0x5ea300] __vbaFreeObjList
0055e6a0  add esp, 0xc 
0055e6a3  lea eax, [ebp - 0xc0] 
0055e6a9  push eax 
0055e6aa  lea ecx, [ebp - 0xb0] 
0055e6b0  push ecx 
0055e6b1  lea edx, [ebp - 0xa0] 
0055e6b7  push edx 
0055e6b8  lea eax, [ebp - 0x90] 
0055e6be  push eax 
0055e6bf  lea ecx, [ebp - 0x80] 
0055e6c2  push ecx 
0055e6c3  push 5 
0055e6c5  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055e6cb  mov eax, dword ptr [0x5e136c] 
0055e6d0  add esp, 0x18 
0055e6d3  test eax, eax 
0055e6d5  jne 0x55e6e7 
0055e6d7  push 0x5e136c 
0055e6dc  push 0x40c8e8 
0055e6e1  call dword ptr [0x5ea460] __vbaNew2
0055e6e7  mov ebx, dword ptr [0x5e136c] 
0055e6ed  xor edx, edx 
0055e6ef  mov dx, word ptr [0x5e0088] 
0055e6f6  push 0x40e3e0 
0055e6fb  mov dword ptr [ebp - 0xfc], ebx 
0055e701  push edx 
0055e702  call dword ptr [0x5ea2b8] __vbaStrI2
0055e708  mov edx, eax 
0055e70a  lea ecx, [ebp - 0x4c] 
0055e70d  call dword ptr [0x5ea4e8] __vbaStrMove
0055e713  push eax 
0055e714  call dword ptr [0x5ea318] __vbaStrCat
0055e71a  mov edx, eax 
0055e71c  lea ecx, [ebp - 0x50] 
0055e71f  call dword ptr [0x5ea4e8] __vbaStrMove
0055e725  push eax 
0055e726  push 0x40e62c 
0055e72b  call dword ptr [0x5ea318] __vbaStrCat
0055e731  mov dword ptr [ebp - 0x78], eax 
0055e734  lea eax, [ebp - 0x5c] 
0055e737  push eax 
0055e738  lea ecx, [ebp - 0x34] 
0055e73b  mov dword ptr [ebp - 0x80], 8 
0055e742  mov ebx, dword ptr [ebx] 
0055e744  push ecx 
0055e745  call dword ptr [0x5ea450] __vbaI2Var
0055e74b  mov ecx, dword ptr [ebp - 0x7c] 
0055e74e  mov dword ptr [ebp - 0x440], ebx 
0055e754  mov ebx, dword ptr [ebp - 0xfc] 
0055e75a  push eax 
0055e75b  mov eax, dword ptr [ebp - 0x80] 
0055e75e  sub esp, 0x10 
0055e761  mov edx, esp 
0055e763  mov dword ptr [edx], eax 
0055e765  mov eax, dword ptr [ebp - 0x78] 
0055e768  mov dword ptr [edx + 4], ecx 
0055e76b  mov ecx, dword ptr [ebp - 0x74] 
0055e76e  mov dword ptr [edx + 8], eax 
0055e771  mov dword ptr [edx + 0xc], ecx 
0055e774  mov edx, dword ptr [ebp - 0x440] 
0055e77a  push ebx 
0055e77b  call dword ptr [edx + 0x34] 
0055e77e  test eax, eax 
0055e780  jge 0x55e791 
0055e782  push 0x34 
0055e784  push 0x40c8d8 
0055e789  push ebx 
0055e78a  push eax 
0055e78b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055e791  mov eax, dword ptr [esi] 
0055e793  push 0x40c928 
0055e798  push 0 
0055e79a  push 4 
0055e79c  push esi 
0055e79d  call dword ptr [eax + 0x3bc] 
0055e7a3  push eax 
0055e7a4  lea ecx, [ebp - 0x60] 
0055e7a7  push ecx 
0055e7a8  call edi 
0055e7aa  push eax 
0055e7ab  lea edx, [ebp - 0x90] 
0055e7b1  push edx 
0055e7b2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055e7b8  add esp, 0x10 
0055e7bb  push eax 
0055e7bc  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055e7c2  push eax 
0055e7c3  lea eax, [ebp - 0x64] 
0055e7c6  push eax 
0055e7c7  call edi 
0055e7c9  mov ebx, eax 
0055e7cb  mov eax, dword ptr [ebp - 0x5c] 
0055e7ce  mov dword ptr [ebp - 0xb8], eax 
0055e7d4  lea edx, [ebp - 0x68] 
0055e7d7  push edx 
0055e7d8  lea eax, [ebp - 0xc0] 
0055e7de  push eax 
0055e7df  lea edx, [ebp - 0xb0] 
0055e7e5  push edx 
0055e7e6  lea eax, [ebp - 0xa0] 
0055e7ec  push eax 
0055e7ed  mov dword ptr [ebp - 0x5c], 0 
0055e7f4  mov dword ptr [ebp - 0xc0], 9 
0055e7fe  mov dword ptr [ebp - 0xa8], 0x80020004 
0055e808  mov dword ptr [ebp - 0xb0], 0xa 
0055e812  mov dword ptr [ebp - 0x98], 7 
0055e81c  mov dword ptr [ebp - 0xa0], 2 
0055e826  mov ecx, dword ptr [ebx] 
0055e828  push ebx 
0055e829  call dword ptr [ecx + 0x2c] 
0055e82c  test eax, eax 
0055e82e  jge 0x55e83f 
0055e830  push 0x2c 
0055e832  push 0x40c928 
0055e837  push ebx 
0055e838  push eax 
0055e839  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055e83f  mov eax, dword ptr [ebp - 0x68] 
0055e842  push eax 
0055e843  lea ecx, [ebp - 0x48] 
0055e846  push ecx 
0055e847  mov dword ptr [ebp - 0x68], 0 
0055e84e  call dword ptr [0x5ea478] __vbaVarSetObj
0055e854  lea edx, [ebp - 0x50] 
0055e857  push edx 
0055e858  lea eax, [ebp - 0x4c] 
0055e85b  push eax 
0055e85c  push 2 
0055e85e  call dword ptr [0x5ea484] __vbaFreeStrList
0055e864  add esp, 0xc 
0055e867  lea ecx, [ebp - 0x64] 
0055e86a  push ecx 
0055e86b  lea edx, [ebp - 0x60] 
0055e86e  push edx 
0055e86f  push 2 
0055e871  call dword ptr [0x5ea300] __vbaFreeObjList
0055e877  add esp, 0xc 
0055e87a  lea eax, [ebp - 0xc0] 
0055e880  push eax 
0055e881  lea ecx, [ebp - 0xb0] 
0055e887  push ecx 
0055e888  lea edx, [ebp - 0xa0] 
0055e88e  push edx 
0055e88f  lea eax, [ebp - 0x90] 
0055e895  push eax 
0055e896  lea ecx, [ebp - 0x80] 
0055e899  push ecx 
0055e89a  push 5 
0055e89c  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055e8a2  mov eax, dword ptr [0x5e136c] 
0055e8a7  add esp, 0x18 
0055e8aa  test eax, eax 
0055e8ac  jne 0x55e8be 
0055e8ae  push 0x5e136c 
0055e8b3  push 0x40c8e8 
0055e8b8  call dword ptr [0x5ea460] __vbaNew2
0055e8be  mov ebx, dword ptr [0x5e136c] 
0055e8c4  xor edx, edx 
0055e8c6  mov dx, word ptr [0x5e0088] 
0055e8cd  push 0x40e428 
0055e8d2  mov dword ptr [ebp - 0xfc], ebx 
0055e8d8  push edx 
0055e8d9  call dword ptr [0x5ea2b8] __vbaStrI2
0055e8df  mov edx, eax 
0055e8e1  lea ecx, [ebp - 0x4c] 
0055e8e4  call dword ptr [0x5ea4e8] __vbaStrMove
0055e8ea  push eax 
0055e8eb  call dword ptr [0x5ea318] __vbaStrCat
0055e8f1  mov edx, eax 
0055e8f3  lea ecx, [ebp - 0x50] 
0055e8f6  call dword ptr [0x5ea4e8] __vbaStrMove
0055e8fc  push eax 
0055e8fd  push 0x40e644 
0055e902  call dword ptr [0x5ea318] __vbaStrCat
0055e908  mov dword ptr [ebp - 0x78], eax 
0055e90b  lea eax, [ebp - 0x5c] 
0055e90e  push eax 
0055e90f  lea ecx, [ebp - 0x34] 
0055e912  mov dword ptr [ebp - 0x80], 8 
0055e919  mov ebx, dword ptr [ebx] 
0055e91b  push ecx 
0055e91c  call dword ptr [0x5ea450] __vbaI2Var
0055e922  mov ecx, dword ptr [ebp - 0x7c] 
0055e925  mov dword ptr [ebp - 0x444], ebx 
0055e92b  mov ebx, dword ptr [ebp - 0xfc] 
0055e931  push eax 
0055e932  mov eax, dword ptr [ebp - 0x80] 
0055e935  sub esp, 0x10 
0055e938  mov edx, esp 
0055e93a  mov dword ptr [edx], eax 
0055e93c  mov eax, dword ptr [ebp - 0x78] 
0055e93f  mov dword ptr [edx + 4], ecx 
0055e942  mov ecx, dword ptr [ebp - 0x74] 
0055e945  mov dword ptr [edx + 8], eax 
0055e948  mov dword ptr [edx + 0xc], ecx 
0055e94b  mov edx, dword ptr [ebp - 0x444] 
0055e951  push ebx 
0055e952  call dword ptr [edx + 0x34] 
0055e955  test eax, eax 
0055e957  jge 0x55e968 
0055e959  push 0x34 
0055e95b  push 0x40c8d8 
0055e960  push ebx 
0055e961  push eax 
0055e962  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055e968  mov eax, dword ptr [esi] 
0055e96a  push 0x40c928 
0055e96f  push 0 
0055e971  push 4 
0055e973  push esi 
0055e974  call dword ptr [eax + 0x3bc] 
0055e97a  push eax 
0055e97b  lea ecx, [ebp - 0x60] 
0055e97e  push ecx 
0055e97f  call edi 
0055e981  push eax 
0055e982  lea edx, [ebp - 0x90] 
0055e988  push edx 
0055e989  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055e98f  add esp, 0x10 
0055e992  push eax 
0055e993  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055e999  push eax 
0055e99a  lea eax, [ebp - 0x64] 
0055e99d  push eax 
0055e99e  call edi 
0055e9a0  mov ebx, eax 
0055e9a2  mov eax, dword ptr [ebp - 0x5c] 
0055e9a5  mov dword ptr [ebp - 0xb8], eax 
0055e9ab  lea edx, [ebp - 0x68] 
0055e9ae  push edx 
0055e9af  lea eax, [ebp - 0xc0] 
0055e9b5  push eax 
0055e9b6  lea edx, [ebp - 0xb0] 
0055e9bc  push edx 
0055e9bd  lea eax, [ebp - 0xa0] 
0055e9c3  push eax 
0055e9c4  mov dword ptr [ebp - 0x5c], 0 
0055e9cb  mov dword ptr [ebp - 0xc0], 9 
0055e9d5  mov dword ptr [ebp - 0xa8], 0x80020004 
0055e9df  mov dword ptr [ebp - 0xb0], 0xa 
0055e9e9  mov dword ptr [ebp - 0x98], 8 
0055e9f3  mov dword ptr [ebp - 0xa0], 2 
0055e9fd  mov ecx, dword ptr [ebx] 
0055e9ff  push ebx 
0055ea00  call dword ptr [ecx + 0x2c] 
0055ea03  test eax, eax 
0055ea05  jge 0x55ea16 
0055ea07  push 0x2c 
0055ea09  push 0x40c928 
0055ea0e  push ebx 
0055ea0f  push eax 
0055ea10  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ea16  mov eax, dword ptr [ebp - 0x68] 
0055ea19  push eax 
0055ea1a  lea ecx, [ebp - 0x48] 
0055ea1d  push ecx 
0055ea1e  mov dword ptr [ebp - 0x68], 0 
0055ea25  call dword ptr [0x5ea478] __vbaVarSetObj
0055ea2b  lea edx, [ebp - 0x50] 
0055ea2e  push edx 
0055ea2f  lea eax, [ebp - 0x4c] 
0055ea32  push eax 
0055ea33  push 2 
0055ea35  call dword ptr [0x5ea484] __vbaFreeStrList
0055ea3b  add esp, 0xc 
0055ea3e  lea ecx, [ebp - 0x64] 
0055ea41  push ecx 
0055ea42  lea edx, [ebp - 0x60] 
0055ea45  push edx 
0055ea46  push 2 
0055ea48  call dword ptr [0x5ea300] __vbaFreeObjList
0055ea4e  add esp, 0xc 
0055ea51  lea eax, [ebp - 0xc0] 
0055ea57  push eax 
0055ea58  lea ecx, [ebp - 0xb0] 
0055ea5e  push ecx 
0055ea5f  lea edx, [ebp - 0xa0] 
0055ea65  push edx 
0055ea66  lea eax, [ebp - 0x90] 
0055ea6c  push eax 
0055ea6d  lea ecx, [ebp - 0x80] 
0055ea70  push ecx 
0055ea71  push 5 
0055ea73  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055ea79  mov ebx, dword ptr [0x5ea3fc] 
0055ea7f  add esp, 0x18 
0055ea82  mov ecx, 5 
0055ea87  call ebx 
0055ea89  mov ecx, 1 
0055ea8e  mov byte ptr [ebp - 0x140], al 
0055ea94  call ebx 
0055ea96  mov byte ptr [esi + 0x3c], al 
0055ea99  mov al, byte ptr [esi + 0x3c] 
0055ea9c  mov dl, byte ptr [ebp - 0x140] 
0055eaa2  cmp al, dl 
0055eaa4  mov eax, dword ptr [0x5e136c] 
0055eaa9  ja 0x55ecbb 
0055eaaf  test eax, eax 
0055eab1  jne 0x55eac3 
0055eab3  push 0x5e136c 
0055eab8  push 0x40c8e8 
0055eabd  call dword ptr [0x5ea460] __vbaNew2
0055eac3  mov eax, dword ptr [0x5e136c] 
0055eac8  xor ecx, ecx 
0055eaca  mov cx, word ptr [0x5e0088] 
0055ead1  push 0x40c93c 
0055ead6  mov dword ptr [ebp - 0xfc], eax 
0055eadc  push ecx 
0055eadd  call dword ptr [0x5ea2b8] __vbaStrI2
0055eae3  mov ebx, dword ptr [0x5ea4e8] 
0055eae9  mov edx, eax 
0055eaeb  lea ecx, [ebp - 0x4c] 
0055eaee  call ebx 
0055eaf0  push eax 
0055eaf1  call dword ptr [0x5ea318] __vbaStrCat
0055eaf7  mov edx, eax 
0055eaf9  lea ecx, [ebp - 0x50] 
0055eafc  call ebx 
0055eafe  push eax 
0055eaff  push 0x40e654 
0055eb04  call dword ptr [0x5ea318] __vbaStrCat
0055eb0a  mov edx, eax 
0055eb0c  lea ecx, [ebp - 0x54] 
0055eb0f  call ebx 
0055eb11  xor edx, edx 
0055eb13  mov dl, byte ptr [esi + 0x3c] 
0055eb16  push eax 
0055eb17  push edx 
0055eb18  call dword ptr [0x5ea410] __vbaStrUI1
0055eb1e  mov edx, eax 
0055eb20  lea ecx, [ebp - 0x58] 
0055eb23  call ebx 
0055eb25  push eax 
0055eb26  call dword ptr [0x5ea318] __vbaStrCat
0055eb2c  lea ecx, [ebp - 0x5c] 
0055eb2f  mov dword ptr [ebp - 0x78], eax 
0055eb32  mov eax, dword ptr [ebp - 0xfc] 
0055eb38  push ecx 
0055eb39  lea edx, [ebp - 0x34] 
0055eb3c  mov dword ptr [ebp - 0x80], 8 
0055eb43  mov ebx, dword ptr [eax] 
0055eb45  push edx 
0055eb46  call dword ptr [0x5ea450] __vbaI2Var
0055eb4c  mov ecx, dword ptr [ebp - 0x80] 
0055eb4f  mov edx, dword ptr [ebp - 0x7c] 
0055eb52  mov dword ptr [ebp - 0x448], ebx 
0055eb58  mov ebx, dword ptr [ebp - 0xfc] 
0055eb5e  push eax 
0055eb5f  sub esp, 0x10 
0055eb62  mov eax, esp 
0055eb64  mov dword ptr [eax], ecx 
0055eb66  mov ecx, dword ptr [ebp - 0x78] 
0055eb69  mov dword ptr [eax + 4], edx 
0055eb6c  mov edx, dword ptr [ebp - 0x74] 
0055eb6f  mov dword ptr [eax + 8], ecx 
0055eb72  mov dword ptr [eax + 0xc], edx 
0055eb75  mov eax, dword ptr [ebp - 0x448] 
0055eb7b  push ebx 
0055eb7c  call dword ptr [eax + 0x34] 
0055eb7f  test eax, eax 
0055eb81  jge 0x55eb92 
0055eb83  push 0x34 
0055eb85  push 0x40c8d8 
0055eb8a  push ebx 
0055eb8b  push eax 
0055eb8c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055eb92  mov ecx, dword ptr [esi] 
0055eb94  push 0x40c928 
0055eb99  push 0 
0055eb9b  push 4 
0055eb9d  push esi 
0055eb9e  call dword ptr [ecx + 0x3b8] 
0055eba4  push eax 
0055eba5  lea edx, [ebp - 0x60] 
0055eba8  push edx 
0055eba9  call edi 
0055ebab  push eax 
0055ebac  lea eax, [ebp - 0x90] 
0055ebb2  push eax 
0055ebb3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055ebb9  add esp, 0x10 
0055ebbc  push eax 
0055ebbd  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055ebc3  push eax 
0055ebc4  lea ecx, [ebp - 0x64] 
0055ebc7  push ecx 
0055ebc8  call edi 
0055ebca  mov ebx, eax 
0055ebcc  mov eax, dword ptr [ebp - 0x5c] 
0055ebcf  mov dword ptr [ebp - 0xa8], eax 
0055ebd5  lea eax, [esi + 0x3c] 
0055ebd8  mov dword ptr [ebp - 0xc8], eax 
0055ebde  lea eax, [ebp - 0x68] 
0055ebe1  push eax 
0055ebe2  lea ecx, [ebp - 0xb0] 
0055ebe8  push ecx 
0055ebe9  lea eax, [ebp - 0xa0] 
0055ebef  push eax 
0055ebf0  lea ecx, [ebp - 0xd0] 
0055ebf6  push ecx 
0055ebf7  mov dword ptr [ebp - 0x5c], 0 
0055ebfe  mov dword ptr [ebp - 0xb0], 9 
0055ec08  mov dword ptr [ebp - 0x98], 0x80020004 
0055ec12  mov dword ptr [ebp - 0xa0], 0xa 
0055ec1c  mov dword ptr [ebp - 0xd0], 0x4011 
0055ec26  mov edx, dword ptr [ebx] 
0055ec28  push ebx 
0055ec29  call dword ptr [edx + 0x2c] 
0055ec2c  test eax, eax 
0055ec2e  jge 0x55ec3f 
0055ec30  push 0x2c 
0055ec32  push 0x40c928 
0055ec37  push ebx 
0055ec38  push eax 
0055ec39  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ec3f  mov eax, dword ptr [ebp - 0x68] 
0055ec42  push eax 
0055ec43  lea edx, [ebp - 0x48] 
0055ec46  push edx 
0055ec47  mov dword ptr [ebp - 0x68], 0 
0055ec4e  call dword ptr [0x5ea478] __vbaVarSetObj
0055ec54  lea eax, [ebp - 0x58] 
0055ec57  push eax 
0055ec58  lea ecx, [ebp - 0x54] 
0055ec5b  push ecx 
0055ec5c  lea edx, [ebp - 0x50] 
0055ec5f  push edx 
0055ec60  lea eax, [ebp - 0x4c] 
0055ec63  push eax 
0055ec64  push 4 
0055ec66  call dword ptr [0x5ea484] __vbaFreeStrList
0055ec6c  add esp, 0x14 
0055ec6f  lea ecx, [ebp - 0x64] 
0055ec72  push ecx 
0055ec73  lea edx, [ebp - 0x60] 
0055ec76  push edx 
0055ec77  push 2 
0055ec79  call dword ptr [0x5ea300] __vbaFreeObjList
0055ec7f  add esp, 0xc 
0055ec82  lea eax, [ebp - 0xb0] 
0055ec88  push eax 
0055ec89  lea ecx, [ebp - 0xa0] 
0055ec8f  push ecx 
0055ec90  lea edx, [ebp - 0x90] 
0055ec96  push edx 
0055ec97  lea eax, [ebp - 0x80] 
0055ec9a  push eax 
0055ec9b  push 4 
0055ec9d  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055eca3  mov cl, byte ptr [esi + 0x3c] 
0055eca6  mov al, 1 
0055eca8  add esp, 0x14 
0055ecab  add cl, al 
0055ecad  jb 0x563e87 
0055ecb3  mov byte ptr [esi + 0x3c], cl 
0055ecb6  jmp 0x55ea99 
0055ecbb  test eax, eax 
0055ecbd  jne 0x55eccf 
0055ecbf  push 0x5e136c 
0055ecc4  push 0x40c8e8 
0055ecc9  call dword ptr [0x5ea460] __vbaNew2
0055eccf  mov ebx, dword ptr [0x5e136c] 
0055ecd5  xor edx, edx 
0055ecd7  mov dx, word ptr [0x5e0088] 
0055ecde  push 0x40e3e0 
0055ece3  mov dword ptr [ebp - 0xfc], ebx 
0055ece9  push edx 
0055ecea  call dword ptr [0x5ea2b8] __vbaStrI2
0055ecf0  mov edx, eax 
0055ecf2  lea ecx, [ebp - 0x4c] 
0055ecf5  call dword ptr [0x5ea4e8] __vbaStrMove
0055ecfb  push eax 
0055ecfc  call dword ptr [0x5ea318] __vbaStrCat
0055ed02  mov edx, eax 
0055ed04  lea ecx, [ebp - 0x50] 
0055ed07  call dword ptr [0x5ea4e8] __vbaStrMove
0055ed0d  push eax 
0055ed0e  push 0x40e668 
0055ed13  call dword ptr [0x5ea318] __vbaStrCat
0055ed19  mov dword ptr [ebp - 0x78], eax 
0055ed1c  lea eax, [ebp - 0x5c] 
0055ed1f  push eax 
0055ed20  lea ecx, [ebp - 0x34] 
0055ed23  mov dword ptr [ebp - 0x80], 8 
0055ed2a  mov ebx, dword ptr [ebx] 
0055ed2c  push ecx 
0055ed2d  call dword ptr [0x5ea450] __vbaI2Var
0055ed33  mov ecx, dword ptr [ebp - 0x7c] 
0055ed36  mov dword ptr [ebp - 0x44c], ebx 
0055ed3c  mov ebx, dword ptr [ebp - 0xfc] 
0055ed42  push eax 
0055ed43  mov eax, dword ptr [ebp - 0x80] 
0055ed46  sub esp, 0x10 
0055ed49  mov edx, esp 
0055ed4b  mov dword ptr [edx], eax 
0055ed4d  mov eax, dword ptr [ebp - 0x78] 
0055ed50  mov dword ptr [edx + 4], ecx 
0055ed53  mov ecx, dword ptr [ebp - 0x74] 
0055ed56  mov dword ptr [edx + 8], eax 
0055ed59  mov dword ptr [edx + 0xc], ecx 
0055ed5c  mov edx, dword ptr [ebp - 0x44c] 
0055ed62  push ebx 
0055ed63  call dword ptr [edx + 0x34] 
0055ed66  test eax, eax 
0055ed68  jge 0x55ed79 
0055ed6a  push 0x34 
0055ed6c  push 0x40c8d8 
0055ed71  push ebx 
0055ed72  push eax 
0055ed73  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ed79  mov eax, dword ptr [esi] 
0055ed7b  push 0x40c928 
0055ed80  push 0 
0055ed82  push 4 
0055ed84  push esi 
0055ed85  call dword ptr [eax + 0x3b8] 
0055ed8b  push eax 
0055ed8c  lea ecx, [ebp - 0x60] 
0055ed8f  push ecx 
0055ed90  call edi 
0055ed92  push eax 
0055ed93  lea edx, [ebp - 0x90] 
0055ed99  push edx 
0055ed9a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055eda0  add esp, 0x10 
0055eda3  push eax 
0055eda4  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055edaa  push eax 
0055edab  lea eax, [ebp - 0x64] 
0055edae  push eax 
0055edaf  call edi 
0055edb1  mov ebx, eax 
0055edb3  mov eax, dword ptr [ebp - 0x5c] 
0055edb6  mov dword ptr [ebp - 0xb8], eax 
0055edbc  lea edx, [ebp - 0x68] 
0055edbf  push edx 
0055edc0  lea eax, [ebp - 0xc0] 
0055edc6  push eax 
0055edc7  lea edx, [ebp - 0xb0] 
0055edcd  push edx 
0055edce  lea eax, [ebp - 0xa0] 
0055edd4  push eax 
0055edd5  mov dword ptr [ebp - 0x5c], 0 
0055eddc  mov dword ptr [ebp - 0xc0], 9 
0055ede6  mov dword ptr [ebp - 0xa8], 0x80020004 
0055edf0  mov dword ptr [ebp - 0xb0], 0xa 
0055edfa  mov dword ptr [ebp - 0x98], 6 
0055ee04  mov dword ptr [ebp - 0xa0], 2 
0055ee0e  mov ecx, dword ptr [ebx] 
0055ee10  push ebx 
0055ee11  call dword ptr [ecx + 0x2c] 
0055ee14  test eax, eax 
0055ee16  jge 0x55ee27 
0055ee18  push 0x2c 
0055ee1a  push 0x40c928 
0055ee1f  push ebx 
0055ee20  push eax 
0055ee21  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ee27  mov eax, dword ptr [ebp - 0x68] 
0055ee2a  push eax 
0055ee2b  lea ecx, [ebp - 0x48] 
0055ee2e  push ecx 
0055ee2f  mov dword ptr [ebp - 0x68], 0 
0055ee36  call dword ptr [0x5ea478] __vbaVarSetObj
0055ee3c  lea edx, [ebp - 0x50] 
0055ee3f  push edx 
0055ee40  lea eax, [ebp - 0x4c] 
0055ee43  push eax 
0055ee44  push 2 
0055ee46  call dword ptr [0x5ea484] __vbaFreeStrList
0055ee4c  add esp, 0xc 
0055ee4f  lea ecx, [ebp - 0x64] 
0055ee52  push ecx 
0055ee53  lea edx, [ebp - 0x60] 
0055ee56  push edx 
0055ee57  push 2 
0055ee59  call dword ptr [0x5ea300] __vbaFreeObjList
0055ee5f  add esp, 0xc 
0055ee62  lea eax, [ebp - 0xc0] 
0055ee68  push eax 
0055ee69  lea ecx, [ebp - 0xb0] 
0055ee6f  push ecx 
0055ee70  lea edx, [ebp - 0xa0] 
0055ee76  push edx 
0055ee77  lea eax, [ebp - 0x90] 
0055ee7d  push eax 
0055ee7e  lea ecx, [ebp - 0x80] 
0055ee81  push ecx 
0055ee82  push 5 
0055ee84  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055ee8a  mov eax, dword ptr [0x5e136c] 
0055ee8f  add esp, 0x18 
0055ee92  test eax, eax 
0055ee94  jne 0x55eea6 
0055ee96  push 0x5e136c 
0055ee9b  push 0x40c8e8 
0055eea0  call dword ptr [0x5ea460] __vbaNew2
0055eea6  mov ebx, dword ptr [0x5e136c] 
0055eeac  xor edx, edx 
0055eeae  mov dx, word ptr [0x5e0088] 
0055eeb5  push 0x40e3e0 
0055eeba  mov dword ptr [ebp - 0xfc], ebx 
0055eec0  push edx 
0055eec1  call dword ptr [0x5ea2b8] __vbaStrI2
0055eec7  mov edx, eax 
0055eec9  lea ecx, [ebp - 0x4c] 
0055eecc  call dword ptr [0x5ea4e8] __vbaStrMove
0055eed2  push eax 
0055eed3  call dword ptr [0x5ea318] __vbaStrCat
0055eed9  mov edx, eax 
0055eedb  lea ecx, [ebp - 0x50] 
0055eede  call dword ptr [0x5ea4e8] __vbaStrMove
0055eee4  push eax 
0055eee5  push 0x40e680 
0055eeea  call dword ptr [0x5ea318] __vbaStrCat
0055eef0  mov dword ptr [ebp - 0x78], eax 
0055eef3  lea eax, [ebp - 0x5c] 
0055eef6  push eax 
0055eef7  lea ecx, [ebp - 0x34] 
0055eefa  mov dword ptr [ebp - 0x80], 8 
0055ef01  mov ebx, dword ptr [ebx] 
0055ef03  push ecx 
0055ef04  call dword ptr [0x5ea450] __vbaI2Var
0055ef0a  mov ecx, dword ptr [ebp - 0x7c] 
0055ef0d  mov dword ptr [ebp - 0x450], ebx 
0055ef13  mov ebx, dword ptr [ebp - 0xfc] 
0055ef19  push eax 
0055ef1a  mov eax, dword ptr [ebp - 0x80] 
0055ef1d  sub esp, 0x10 
0055ef20  mov edx, esp 
0055ef22  mov dword ptr [edx], eax 
0055ef24  mov eax, dword ptr [ebp - 0x78] 
0055ef27  mov dword ptr [edx + 4], ecx 
0055ef2a  mov ecx, dword ptr [ebp - 0x74] 
0055ef2d  mov dword ptr [edx + 8], eax 
0055ef30  mov dword ptr [edx + 0xc], ecx 
0055ef33  mov edx, dword ptr [ebp - 0x450] 
0055ef39  push ebx 
0055ef3a  call dword ptr [edx + 0x34] 
0055ef3d  test eax, eax 
0055ef3f  jge 0x55ef50 
0055ef41  push 0x34 
0055ef43  push 0x40c8d8 
0055ef48  push ebx 
0055ef49  push eax 
0055ef4a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ef50  mov eax, dword ptr [esi] 
0055ef52  push 0x40c928 
0055ef57  push 0 
0055ef59  push 4 
0055ef5b  push esi 
0055ef5c  call dword ptr [eax + 0x3b8] 
0055ef62  push eax 
0055ef63  lea ecx, [ebp - 0x60] 
0055ef66  push ecx 
0055ef67  call edi 
0055ef69  push eax 
0055ef6a  lea edx, [ebp - 0x90] 
0055ef70  push edx 
0055ef71  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055ef77  add esp, 0x10 
0055ef7a  push eax 
0055ef7b  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055ef81  push eax 
0055ef82  lea eax, [ebp - 0x64] 
0055ef85  push eax 
0055ef86  call edi 
0055ef88  mov ebx, eax 
0055ef8a  mov eax, dword ptr [ebp - 0x5c] 
0055ef8d  mov dword ptr [ebp - 0xb8], eax 
0055ef93  lea edx, [ebp - 0x68] 
0055ef96  push edx 
0055ef97  lea eax, [ebp - 0xc0] 
0055ef9d  push eax 
0055ef9e  lea edx, [ebp - 0xb0] 
0055efa4  push edx 
0055efa5  lea eax, [ebp - 0xa0] 
0055efab  push eax 
0055efac  mov dword ptr [ebp - 0x5c], 0 
0055efb3  mov dword ptr [ebp - 0xc0], 9 
0055efbd  mov dword ptr [ebp - 0xa8], 0x80020004 
0055efc7  mov dword ptr [ebp - 0xb0], 0xa 
0055efd1  mov dword ptr [ebp - 0x98], 7 
0055efdb  mov dword ptr [ebp - 0xa0], 2 
0055efe5  mov ecx, dword ptr [ebx] 
0055efe7  push ebx 
0055efe8  call dword ptr [ecx + 0x2c] 
0055efeb  test eax, eax 
0055efed  jge 0x55effe 
0055efef  push 0x2c 
0055eff1  push 0x40c928 
0055eff6  push ebx 
0055eff7  push eax 
0055eff8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055effe  mov eax, dword ptr [ebp - 0x68] 
0055f001  push eax 
0055f002  lea ecx, [ebp - 0x48] 
0055f005  push ecx 
0055f006  mov dword ptr [ebp - 0x68], 0 
0055f00d  call dword ptr [0x5ea478] __vbaVarSetObj
0055f013  lea edx, [ebp - 0x50] 
0055f016  push edx 
0055f017  lea eax, [ebp - 0x4c] 
0055f01a  push eax 
0055f01b  push 2 
0055f01d  call dword ptr [0x5ea484] __vbaFreeStrList
0055f023  add esp, 0xc 
0055f026  lea ecx, [ebp - 0x64] 
0055f029  push ecx 
0055f02a  lea edx, [ebp - 0x60] 
0055f02d  push edx 
0055f02e  push 2 
0055f030  call dword ptr [0x5ea300] __vbaFreeObjList
0055f036  add esp, 0xc 
0055f039  lea eax, [ebp - 0xc0] 
0055f03f  push eax 
0055f040  lea ecx, [ebp - 0xb0] 
0055f046  push ecx 
0055f047  lea edx, [ebp - 0xa0] 
0055f04d  push edx 
0055f04e  lea eax, [ebp - 0x90] 
0055f054  push eax 
0055f055  lea ecx, [ebp - 0x80] 
0055f058  push ecx 
0055f059  push 5 
0055f05b  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055f061  mov eax, dword ptr [0x5e136c] 
0055f066  add esp, 0x18 
0055f069  test eax, eax 
0055f06b  jne 0x55f07d 
0055f06d  push 0x5e136c 
0055f072  push 0x40c8e8 
0055f077  call dword ptr [0x5ea460] __vbaNew2
0055f07d  mov ebx, dword ptr [0x5e136c] 
0055f083  xor edx, edx 
0055f085  mov dx, word ptr [0x5e0088] 
0055f08c  push 0x40e428 
0055f091  mov dword ptr [ebp - 0xfc], ebx 
0055f097  push edx 
0055f098  call dword ptr [0x5ea2b8] __vbaStrI2
0055f09e  mov edx, eax 
0055f0a0  lea ecx, [ebp - 0x4c] 
0055f0a3  call dword ptr [0x5ea4e8] __vbaStrMove
0055f0a9  push eax 
0055f0aa  call dword ptr [0x5ea318] __vbaStrCat
0055f0b0  mov edx, eax 
0055f0b2  lea ecx, [ebp - 0x50] 
0055f0b5  call dword ptr [0x5ea4e8] __vbaStrMove
0055f0bb  push eax 
0055f0bc  push 0x40e698 
0055f0c1  call dword ptr [0x5ea318] __vbaStrCat
0055f0c7  mov dword ptr [ebp - 0x78], eax 
0055f0ca  lea eax, [ebp - 0x5c] 
0055f0cd  push eax 
0055f0ce  lea ecx, [ebp - 0x34] 
0055f0d1  mov dword ptr [ebp - 0x80], 8 
0055f0d8  mov ebx, dword ptr [ebx] 
0055f0da  push ecx 
0055f0db  call dword ptr [0x5ea450] __vbaI2Var
0055f0e1  mov ecx, dword ptr [ebp - 0x7c] 
0055f0e4  mov dword ptr [ebp - 0x454], ebx 
0055f0ea  mov ebx, dword ptr [ebp - 0xfc] 
0055f0f0  push eax 
0055f0f1  mov eax, dword ptr [ebp - 0x80] 
0055f0f4  sub esp, 0x10 
0055f0f7  mov edx, esp 
0055f0f9  mov dword ptr [edx], eax 
0055f0fb  mov eax, dword ptr [ebp - 0x78] 
0055f0fe  mov dword ptr [edx + 4], ecx 
0055f101  mov ecx, dword ptr [ebp - 0x74] 
0055f104  mov dword ptr [edx + 8], eax 
0055f107  mov dword ptr [edx + 0xc], ecx 
0055f10a  mov edx, dword ptr [ebp - 0x454] 
0055f110  push ebx 
0055f111  call dword ptr [edx + 0x34] 
0055f114  test eax, eax 
0055f116  jge 0x55f127 
0055f118  push 0x34 
0055f11a  push 0x40c8d8 
0055f11f  push ebx 
0055f120  push eax 
0055f121  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055f127  mov eax, dword ptr [esi] 
0055f129  push 0x40c928 
0055f12e  push 0 
0055f130  push 4 
0055f132  push esi 
0055f133  call dword ptr [eax + 0x3b8] 
0055f139  push eax 
0055f13a  lea ecx, [ebp - 0x60] 
0055f13d  push ecx 
0055f13e  call edi 
0055f140  push eax 
0055f141  lea edx, [ebp - 0x90] 
0055f147  push edx 
0055f148  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055f14e  add esp, 0x10 
0055f151  push eax 
0055f152  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055f158  push eax 
0055f159  lea eax, [ebp - 0x64] 
0055f15c  push eax 
0055f15d  call edi 
0055f15f  mov ebx, eax 
0055f161  mov eax, dword ptr [ebp - 0x5c] 
0055f164  mov dword ptr [ebp - 0xb8], eax 
0055f16a  lea edx, [ebp - 0x68] 
0055f16d  push edx 
0055f16e  lea eax, [ebp - 0xc0] 
0055f174  push eax 
0055f175  lea edx, [ebp - 0xb0] 
0055f17b  push edx 
0055f17c  lea eax, [ebp - 0xa0] 
0055f182  push eax 
0055f183  mov dword ptr [ebp - 0x5c], 0 
0055f18a  mov dword ptr [ebp - 0xc0], 9 
0055f194  mov dword ptr [ebp - 0xa8], 0x80020004 
0055f19e  mov dword ptr [ebp - 0xb0], 0xa 
0055f1a8  mov dword ptr [ebp - 0x98], 8 
0055f1b2  mov dword ptr [ebp - 0xa0], 2 
0055f1bc  mov ecx, dword ptr [ebx] 
0055f1be  push ebx 
0055f1bf  call dword ptr [ecx + 0x2c] 
0055f1c2  test eax, eax 
0055f1c4  jge 0x55f1d5 
0055f1c6  push 0x2c 
0055f1c8  push 0x40c928 
0055f1cd  push ebx 
0055f1ce  push eax 
0055f1cf  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055f1d5  mov eax, dword ptr [ebp - 0x68] 
0055f1d8  push eax 
0055f1d9  lea ecx, [ebp - 0x48] 
0055f1dc  push ecx 
0055f1dd  mov dword ptr [ebp - 0x68], 0 
0055f1e4  call dword ptr [0x5ea478] __vbaVarSetObj
0055f1ea  lea edx, [ebp - 0x50] 
0055f1ed  push edx 
0055f1ee  lea eax, [ebp - 0x4c] 
0055f1f1  push eax 
0055f1f2  push 2 
0055f1f4  call dword ptr [0x5ea484] __vbaFreeStrList
0055f1fa  add esp, 0xc 
0055f1fd  lea ecx, [ebp - 0x64] 
0055f200  push ecx 
0055f201  lea edx, [ebp - 0x60] 
0055f204  push edx 
0055f205  push 2 
0055f207  call dword ptr [0x5ea300] __vbaFreeObjList
0055f20d  add esp, 0xc 
0055f210  lea eax, [ebp - 0xc0] 
0055f216  push eax 
0055f217  lea ecx, [ebp - 0xb0] 
0055f21d  push ecx 
0055f21e  lea edx, [ebp - 0xa0] 
0055f224  push edx 
0055f225  lea eax, [ebp - 0x90] 
0055f22b  push eax 
0055f22c  lea ecx, [ebp - 0x80] 
0055f22f  push ecx 
0055f230  push 5 
0055f232  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055f238  mov ebx, dword ptr [0x5ea3fc] 
0055f23e  add esp, 0x18 
0055f241  mov ecx, 5 
0055f246  call ebx 
0055f248  mov ecx, 1 
0055f24d  mov byte ptr [ebp - 0x148], al 
0055f253  call ebx 
0055f255  mov byte ptr [esi + 0x3c], al 
0055f258  mov al, byte ptr [esi + 0x3c] 
0055f25b  mov dl, byte ptr [ebp - 0x148] 
0055f261  cmp al, dl 
0055f263  mov eax, dword ptr [0x5e136c] 
0055f268  ja 0x55f47a 
0055f26e  test eax, eax 
0055f270  jne 0x55f282 
0055f272  push 0x5e136c 
0055f277  push 0x40c8e8 
0055f27c  call dword ptr [0x5ea460] __vbaNew2
0055f282  mov eax, dword ptr [0x5e136c] 
0055f287  xor ecx, ecx 
0055f289  mov cx, word ptr [0x5e0088] 
0055f290  push 0x40c93c 
0055f295  mov dword ptr [ebp - 0xfc], eax 
0055f29b  push ecx 
0055f29c  call dword ptr [0x5ea2b8] __vbaStrI2
0055f2a2  mov ebx, dword ptr [0x5ea4e8] 
0055f2a8  mov edx, eax 
0055f2aa  lea ecx, [ebp - 0x4c] 
0055f2ad  call ebx 
0055f2af  push eax 
0055f2b0  call dword ptr [0x5ea318] __vbaStrCat
0055f2b6  mov edx, eax 
0055f2b8  lea ecx, [ebp - 0x50] 
0055f2bb  call ebx 
0055f2bd  push eax 
0055f2be  push 0x40e6a8 
0055f2c3  call dword ptr [0x5ea318] __vbaStrCat
0055f2c9  mov edx, eax 
0055f2cb  lea ecx, [ebp - 0x54] 
0055f2ce  call ebx 
0055f2d0  xor edx, edx 
0055f2d2  mov dl, byte ptr [esi + 0x3c] 
0055f2d5  push eax 
0055f2d6  push edx 
0055f2d7  call dword ptr [0x5ea410] __vbaStrUI1
0055f2dd  mov edx, eax 
0055f2df  lea ecx, [ebp - 0x58] 
0055f2e2  call ebx 
0055f2e4  push eax 
0055f2e5  call dword ptr [0x5ea318] __vbaStrCat
0055f2eb  lea ecx, [ebp - 0x5c] 
0055f2ee  mov dword ptr [ebp - 0x78], eax 
0055f2f1  mov eax, dword ptr [ebp - 0xfc] 
0055f2f7  push ecx 
0055f2f8  lea edx, [ebp - 0x34] 
0055f2fb  mov dword ptr [ebp - 0x80], 8 
0055f302  mov ebx, dword ptr [eax] 
0055f304  push edx 
0055f305  call dword ptr [0x5ea450] __vbaI2Var
0055f30b  mov ecx, dword ptr [ebp - 0x80] 
0055f30e  mov edx, dword ptr [ebp - 0x7c] 
0055f311  mov dword ptr [ebp - 0x458], ebx 
0055f317  mov ebx, dword ptr [ebp - 0xfc] 
0055f31d  push eax 
0055f31e  sub esp, 0x10 
0055f321  mov eax, esp 
0055f323  mov dword ptr [eax], ecx 
0055f325  mov ecx, dword ptr [ebp - 0x78] 
0055f328  mov dword ptr [eax + 4], edx 
0055f32b  mov edx, dword ptr [ebp - 0x74] 
0055f32e  mov dword ptr [eax + 8], ecx 
0055f331  mov dword ptr [eax + 0xc], edx 
0055f334  mov eax, dword ptr [ebp - 0x458] 
0055f33a  push ebx 
0055f33b  call dword ptr [eax + 0x34] 
0055f33e  test eax, eax 
0055f340  jge 0x55f351 
0055f342  push 0x34 
0055f344  push 0x40c8d8 
0055f349  push ebx 
0055f34a  push eax 
0055f34b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055f351  mov ecx, dword ptr [esi] 
0055f353  push 0x40c928 
0055f358  push 0 
0055f35a  push 4 
0055f35c  push esi 
0055f35d  call dword ptr [ecx + 0x3b4] 
0055f363  push eax 
0055f364  lea edx, [ebp - 0x60] 
0055f367  push edx 
0055f368  call edi 
0055f36a  push eax 
0055f36b  lea eax, [ebp - 0x90] 
0055f371  push eax 
0055f372  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055f378  add esp, 0x10 
0055f37b  push eax 
0055f37c  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055f382  push eax 
0055f383  lea ecx, [ebp - 0x64] 
0055f386  push ecx 
0055f387  call edi 
0055f389  mov ebx, eax 
0055f38b  mov eax, dword ptr [ebp - 0x5c] 
0055f38e  mov dword ptr [ebp - 0xa8], eax 
0055f394  lea eax, [esi + 0x3c] 
0055f397  mov dword ptr [ebp - 0xc8], eax 
0055f39d  lea eax, [ebp - 0x68] 
0055f3a0  push eax 
0055f3a1  lea ecx, [ebp - 0xb0] 
0055f3a7  push ecx 
0055f3a8  lea eax, [ebp - 0xa0] 
0055f3ae  push eax 
0055f3af  lea ecx, [ebp - 0xd0] 
0055f3b5  push ecx 
0055f3b6  mov dword ptr [ebp - 0x5c], 0 
0055f3bd  mov dword ptr [ebp - 0xb0], 9 
0055f3c7  mov dword ptr [ebp - 0x98], 0x80020004 
0055f3d1  mov dword ptr [ebp - 0xa0], 0xa 
0055f3db  mov dword ptr [ebp - 0xd0], 0x4011 
0055f3e5  mov edx, dword ptr [ebx] 
0055f3e7  push ebx 
0055f3e8  call dword ptr [edx + 0x2c] 
0055f3eb  test eax, eax 
0055f3ed  jge 0x55f3fe 
0055f3ef  push 0x2c 
0055f3f1  push 0x40c928 
0055f3f6  push ebx 
0055f3f7  push eax 
0055f3f8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055f3fe  mov eax, dword ptr [ebp - 0x68] 
0055f401  push eax 
0055f402  lea edx, [ebp - 0x48] 
0055f405  push edx 
0055f406  mov dword ptr [ebp - 0x68], 0 
0055f40d  call dword ptr [0x5ea478] __vbaVarSetObj
0055f413  lea eax, [ebp - 0x58] 
0055f416  push eax 
0055f417  lea ecx, [ebp - 0x54] 
0055f41a  push ecx 
0055f41b  lea edx, [ebp - 0x50] 
0055f41e  push edx 
0055f41f  lea eax, [ebp - 0x4c] 
0055f422  push eax 
0055f423  push 4 
0055f425  call dword ptr [0x5ea484] __vbaFreeStrList
0055f42b  add esp, 0x14 
0055f42e  lea ecx, [ebp - 0x64] 
0055f431  push ecx 
0055f432  lea edx, [ebp - 0x60] 
0055f435  push edx 
0055f436  push 2 
0055f438  call dword ptr [0x5ea300] __vbaFreeObjList
0055f43e  add esp, 0xc 
0055f441  lea eax, [ebp - 0xb0] 
0055f447  push eax 
0055f448  lea ecx, [ebp - 0xa0] 
0055f44e  push ecx 
0055f44f  lea edx, [ebp - 0x90] 
0055f455  push edx 
0055f456  lea eax, [ebp - 0x80] 
0055f459  push eax 
0055f45a  push 4 
0055f45c  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055f462  mov cl, byte ptr [esi + 0x3c] 
0055f465  mov al, 1 
0055f467  add esp, 0x14 
0055f46a  add cl, al 
0055f46c  jb 0x563e87 
0055f472  mov byte ptr [esi + 0x3c], cl 
0055f475  jmp 0x55f258 
0055f47a  test eax, eax 
0055f47c  jne 0x55f48e 
0055f47e  push 0x5e136c 
0055f483  push 0x40c8e8 
0055f488  call dword ptr [0x5ea460] __vbaNew2
0055f48e  mov ebx, dword ptr [0x5e136c] 
0055f494  xor edx, edx 
0055f496  mov dx, word ptr [0x5e0088] 
0055f49d  push 0x40e3e0 
0055f4a2  mov dword ptr [ebp - 0xfc], ebx 
0055f4a8  push edx 
0055f4a9  call dword ptr [0x5ea2b8] __vbaStrI2
0055f4af  mov edx, eax 
0055f4b1  lea ecx, [ebp - 0x4c] 
0055f4b4  call dword ptr [0x5ea4e8] __vbaStrMove
0055f4ba  push eax 
0055f4bb  call dword ptr [0x5ea318] __vbaStrCat
0055f4c1  mov edx, eax 
0055f4c3  lea ecx, [ebp - 0x50] 
0055f4c6  call dword ptr [0x5ea4e8] __vbaStrMove
0055f4cc  push eax 
0055f4cd  push 0x40e6b8 
0055f4d2  call dword ptr [0x5ea318] __vbaStrCat
0055f4d8  mov dword ptr [ebp - 0x78], eax 
0055f4db  lea eax, [ebp - 0x5c] 
0055f4de  push eax 
0055f4df  lea ecx, [ebp - 0x34] 
0055f4e2  mov dword ptr [ebp - 0x80], 8 
0055f4e9  mov ebx, dword ptr [ebx] 
0055f4eb  push ecx 
0055f4ec  call dword ptr [0x5ea450] __vbaI2Var
0055f4f2  mov ecx, dword ptr [ebp - 0x7c] 
0055f4f5  mov dword ptr [ebp - 0x45c], ebx 
0055f4fb  mov ebx, dword ptr [ebp - 0xfc] 
0055f501  push eax 
0055f502  mov eax, dword ptr [ebp - 0x80] 
0055f505  sub esp, 0x10 
0055f508  mov edx, esp 
0055f50a  mov dword ptr [edx], eax 
0055f50c  mov eax, dword ptr [ebp - 0x78] 
0055f50f  mov dword ptr [edx + 4], ecx 
0055f512  mov ecx, dword ptr [ebp - 0x74] 
0055f515  mov dword ptr [edx + 8], eax 
0055f518  mov dword ptr [edx + 0xc], ecx 
0055f51b  mov edx, dword ptr [ebp - 0x45c] 
0055f521  push ebx 
0055f522  call dword ptr [edx + 0x34] 
0055f525  test eax, eax 
0055f527  jge 0x55f538 
0055f529  push 0x34 
0055f52b  push 0x40c8d8 
0055f530  push ebx 
0055f531  push eax 
0055f532  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055f538  mov eax, dword ptr [esi] 
0055f53a  push 0x40c928 
0055f53f  push 0 
0055f541  push 4 
0055f543  push esi 
0055f544  call dword ptr [eax + 0x3b4] 
0055f54a  push eax 
0055f54b  lea ecx, [ebp - 0x60] 
0055f54e  push ecx 
0055f54f  call edi 
0055f551  push eax 
0055f552  lea edx, [ebp - 0x90] 
0055f558  push edx 
0055f559  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055f55f  add esp, 0x10 
0055f562  push eax 
0055f563  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055f569  push eax 
0055f56a  lea eax, [ebp - 0x64] 
0055f56d  push eax 
0055f56e  call edi 
0055f570  mov ebx, eax 
0055f572  mov eax, dword ptr [ebp - 0x5c] 
0055f575  mov dword ptr [ebp - 0xb8], eax 
0055f57b  lea edx, [ebp - 0x68] 
0055f57e  push edx 
0055f57f  lea eax, [ebp - 0xc0] 
0055f585  push eax 
0055f586  lea edx, [ebp - 0xb0] 
0055f58c  push edx 
0055f58d  lea eax, [ebp - 0xa0] 
0055f593  push eax 
0055f594  mov dword ptr [ebp - 0x5c], 0 
0055f59b  mov dword ptr [ebp - 0xc0], 9 
0055f5a5  mov dword ptr [ebp - 0xa8], 0x80020004 
0055f5af  mov dword ptr [ebp - 0xb0], 0xa 
0055f5b9  mov dword ptr [ebp - 0x98], 6 
0055f5c3  mov dword ptr [ebp - 0xa0], 2 
0055f5cd  mov ecx, dword ptr [ebx] 
0055f5cf  push ebx 
0055f5d0  call dword ptr [ecx + 0x2c] 
0055f5d3  test eax, eax 
0055f5d5  jge 0x55f5e6 
0055f5d7  push 0x2c 
0055f5d9  push 0x40c928 
0055f5de  push ebx 
0055f5df  push eax 
0055f5e0  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055f5e6  mov eax, dword ptr [ebp - 0x68] 
0055f5e9  push eax 
0055f5ea  lea ecx, [ebp - 0x48] 
0055f5ed  push ecx 
0055f5ee  mov dword ptr [ebp - 0x68], 0 
0055f5f5  call dword ptr [0x5ea478] __vbaVarSetObj
0055f5fb  lea edx, [ebp - 0x50] 
0055f5fe  push edx 
0055f5ff  lea eax, [ebp - 0x4c] 
0055f602  push eax 
0055f603  push 2 
0055f605  call dword ptr [0x5ea484] __vbaFreeStrList
0055f60b  add esp, 0xc 
0055f60e  lea ecx, [ebp - 0x64] 
0055f611  push ecx 
0055f612  lea edx, [ebp - 0x60] 
0055f615  push edx 
0055f616  push 2 
0055f618  call dword ptr [0x5ea300] __vbaFreeObjList
0055f61e  add esp, 0xc 
0055f621  lea eax, [ebp - 0xc0] 
0055f627  push eax 
0055f628  lea ecx, [ebp - 0xb0] 
0055f62e  push ecx 
0055f62f  lea edx, [ebp - 0xa0] 
0055f635  push edx 
0055f636  lea eax, [ebp - 0x90] 
0055f63c  push eax 
0055f63d  lea ecx, [ebp - 0x80] 
0055f640  push ecx 
0055f641  push 5 
0055f643  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055f649  mov eax, dword ptr [0x5e136c] 
0055f64e  add esp, 0x18 
0055f651  test eax, eax 
0055f653  jne 0x55f665 
0055f655  push 0x5e136c 
0055f65a  push 0x40c8e8 
0055f65f  call dword ptr [0x5ea460] __vbaNew2
0055f665  mov ebx, dword ptr [0x5e136c] 
0055f66b  xor edx, edx 
0055f66d  mov dx, word ptr [0x5e0088] 
0055f674  push 0x40e3e0 
0055f679  mov dword ptr [ebp - 0xfc], ebx 
0055f67f  push edx 
0055f680  call dword ptr [0x5ea2b8] __vbaStrI2
0055f686  mov edx, eax 
0055f688  lea ecx, [ebp - 0x4c] 
0055f68b  call dword ptr [0x5ea4e8] __vbaStrMove
0055f691  push eax 
0055f692  call dword ptr [0x5ea318] __vbaStrCat
0055f698  mov edx, eax 
0055f69a  lea ecx, [ebp - 0x50] 
0055f69d  call dword ptr [0x5ea4e8] __vbaStrMove
0055f6a3  push eax 
0055f6a4  push 0x40e6d0 
0055f6a9  call dword ptr [0x5ea318] __vbaStrCat
0055f6af  mov dword ptr [ebp - 0x78], eax 
0055f6b2  lea eax, [ebp - 0x5c] 
0055f6b5  push eax 
0055f6b6  lea ecx, [ebp - 0x34] 
0055f6b9  mov dword ptr [ebp - 0x80], 8 
0055f6c0  mov ebx, dword ptr [ebx] 
0055f6c2  push ecx 
0055f6c3  call dword ptr [0x5ea450] __vbaI2Var
0055f6c9  mov ecx, dword ptr [ebp - 0x7c] 
0055f6cc  mov dword ptr [ebp - 0x460], ebx 
0055f6d2  mov ebx, dword ptr [ebp - 0xfc] 
0055f6d8  push eax 
0055f6d9  mov eax, dword ptr [ebp - 0x80] 
0055f6dc  sub esp, 0x10 
0055f6df  mov edx, esp 
0055f6e1  mov dword ptr [edx], eax 
0055f6e3  mov eax, dword ptr [ebp - 0x78] 
0055f6e6  mov dword ptr [edx + 4], ecx 
0055f6e9  mov ecx, dword ptr [ebp - 0x74] 
0055f6ec  mov dword ptr [edx + 8], eax 
0055f6ef  mov dword ptr [edx + 0xc], ecx 
0055f6f2  mov edx, dword ptr [ebp - 0x460] 
0055f6f8  push ebx 
0055f6f9  call dword ptr [edx + 0x34] 
0055f6fc  test eax, eax 
0055f6fe  jge 0x55f70f 
0055f700  push 0x34 
0055f702  push 0x40c8d8 
0055f707  push ebx 
0055f708  push eax 
0055f709  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055f70f  mov eax, dword ptr [esi] 
0055f711  push 0x40c928 
0055f716  push 0 
0055f718  push 4 
0055f71a  push esi 
0055f71b  call dword ptr [eax + 0x3b4] 
0055f721  push eax 
0055f722  lea ecx, [ebp - 0x60] 
0055f725  push ecx 
0055f726  call edi 
0055f728  push eax 
0055f729  lea edx, [ebp - 0x90] 
0055f72f  push edx 
0055f730  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055f736  add esp, 0x10 
0055f739  push eax 
0055f73a  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055f740  push eax 
0055f741  lea eax, [ebp - 0x64] 
0055f744  push eax 
0055f745  call edi 
0055f747  mov ebx, eax 
0055f749  mov eax, dword ptr [ebp - 0x5c] 
0055f74c  mov dword ptr [ebp - 0xb8], eax 
0055f752  lea edx, [ebp - 0x68] 
0055f755  push edx 
0055f756  lea eax, [ebp - 0xc0] 
0055f75c  push eax 
0055f75d  lea edx, [ebp - 0xb0] 
0055f763  push edx 
0055f764  lea eax, [ebp - 0xa0] 
0055f76a  push eax 
0055f76b  mov dword ptr [ebp - 0x5c], 0 
0055f772  mov dword ptr [ebp - 0xc0], 9 
0055f77c  mov dword ptr [ebp - 0xa8], 0x80020004 
0055f786  mov dword ptr [ebp - 0xb0], 0xa 
0055f790  mov dword ptr [ebp - 0x98], 7 
0055f79a  mov dword ptr [ebp - 0xa0], 2 
0055f7a4  mov ecx, dword ptr [ebx] 
0055f7a6  push ebx 
0055f7a7  call dword ptr [ecx + 0x2c] 
0055f7aa  test eax, eax 
0055f7ac  jge 0x55f7bd 
0055f7ae  push 0x2c 
0055f7b0  push 0x40c928 
0055f7b5  push ebx 
0055f7b6  push eax 
0055f7b7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055f7bd  mov eax, dword ptr [ebp - 0x68] 
0055f7c0  push eax 
0055f7c1  lea ecx, [ebp - 0x48] 
0055f7c4  push ecx 
0055f7c5  mov dword ptr [ebp - 0x68], 0 
0055f7cc  call dword ptr [0x5ea478] __vbaVarSetObj
0055f7d2  lea edx, [ebp - 0x50] 
0055f7d5  push edx 
0055f7d6  lea eax, [ebp - 0x4c] 
0055f7d9  push eax 
0055f7da  push 2 
0055f7dc  call dword ptr [0x5ea484] __vbaFreeStrList
0055f7e2  add esp, 0xc 
0055f7e5  lea ecx, [ebp - 0x64] 
0055f7e8  push ecx 
0055f7e9  lea edx, [ebp - 0x60] 
0055f7ec  push edx 
0055f7ed  push 2 
0055f7ef  call dword ptr [0x5ea300] __vbaFreeObjList
0055f7f5  add esp, 0xc 
0055f7f8  lea eax, [ebp - 0xc0] 
0055f7fe  push eax 
0055f7ff  lea ecx, [ebp - 0xb0] 
0055f805  push ecx 
0055f806  lea edx, [ebp - 0xa0] 
0055f80c  push edx 
0055f80d  lea eax, [ebp - 0x90] 
0055f813  push eax 
0055f814  lea ecx, [ebp - 0x80] 
0055f817  push ecx 
0055f818  push 5 
0055f81a  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055f820  mov eax, dword ptr [0x5e136c] 
0055f825  add esp, 0x18 
0055f828  test eax, eax 
0055f82a  jne 0x55f83c 
0055f82c  push 0x5e136c 
0055f831  push 0x40c8e8 
0055f836  call dword ptr [0x5ea460] __vbaNew2
0055f83c  mov ebx, dword ptr [0x5e136c] 
0055f842  xor edx, edx 
0055f844  mov dx, word ptr [0x5e0088] 
0055f84b  push 0x40e428 
0055f850  mov dword ptr [ebp - 0xfc], ebx 
0055f856  push edx 
0055f857  call dword ptr [0x5ea2b8] __vbaStrI2
0055f85d  mov edx, eax 
0055f85f  lea ecx, [ebp - 0x4c] 
0055f862  call dword ptr [0x5ea4e8] __vbaStrMove
0055f868  push eax 
0055f869  call dword ptr [0x5ea318] __vbaStrCat
0055f86f  mov edx, eax 
0055f871  lea ecx, [ebp - 0x50] 
0055f874  call dword ptr [0x5ea4e8] __vbaStrMove
0055f87a  push eax 
0055f87b  push 0x40e6e4 
0055f880  call dword ptr [0x5ea318] __vbaStrCat
0055f886  mov dword ptr [ebp - 0x78], eax 
0055f889  lea eax, [ebp - 0x5c] 
0055f88c  push eax 
0055f88d  lea ecx, [ebp - 0x34] 
0055f890  mov dword ptr [ebp - 0x80], 8 
0055f897  mov ebx, dword ptr [ebx] 
0055f899  push ecx 
0055f89a  call dword ptr [0x5ea450] __vbaI2Var
0055f8a0  mov ecx, dword ptr [ebp - 0x7c] 
0055f8a3  mov dword ptr [ebp - 0x464], ebx 
0055f8a9  mov ebx, dword ptr [ebp - 0xfc] 
0055f8af  push eax 
0055f8b0  mov eax, dword ptr [ebp - 0x80] 
0055f8b3  sub esp, 0x10 
0055f8b6  mov edx, esp 
0055f8b8  mov dword ptr [edx], eax 
0055f8ba  mov eax, dword ptr [ebp - 0x78] 
0055f8bd  mov dword ptr [edx + 4], ecx 
0055f8c0  mov ecx, dword ptr [ebp - 0x74] 
0055f8c3  mov dword ptr [edx + 8], eax 
0055f8c6  mov dword ptr [edx + 0xc], ecx 
0055f8c9  mov edx, dword ptr [ebp - 0x464] 
0055f8cf  push ebx 
0055f8d0  call dword ptr [edx + 0x34] 
0055f8d3  test eax, eax 
0055f8d5  jge 0x55f8e6 
0055f8d7  push 0x34 
0055f8d9  push 0x40c8d8 
0055f8de  push ebx 
0055f8df  push eax 
0055f8e0  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055f8e6  mov eax, dword ptr [esi] 
0055f8e8  push 0x40c928 
0055f8ed  push 0 
0055f8ef  push 4 
0055f8f1  push esi 
0055f8f2  call dword ptr [eax + 0x3b4] 
0055f8f8  push eax 
0055f8f9  lea ecx, [ebp - 0x60] 
0055f8fc  push ecx 
0055f8fd  call edi 
0055f8ff  push eax 
0055f900  lea edx, [ebp - 0x90] 
0055f906  push edx 
0055f907  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055f90d  add esp, 0x10 
0055f910  push eax 
0055f911  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055f917  push eax 
0055f918  lea eax, [ebp - 0x64] 
0055f91b  push eax 
0055f91c  call edi 
0055f91e  mov ebx, eax 
0055f920  mov eax, dword ptr [ebp - 0x5c] 
0055f923  mov dword ptr [ebp - 0xb8], eax 
0055f929  lea edx, [ebp - 0x68] 
0055f92c  push edx 
0055f92d  lea eax, [ebp - 0xc0] 
0055f933  push eax 
0055f934  lea edx, [ebp - 0xb0] 
0055f93a  push edx 
0055f93b  lea eax, [ebp - 0xa0] 
0055f941  push eax 
0055f942  mov dword ptr [ebp - 0x5c], 0 
0055f949  mov dword ptr [ebp - 0xc0], 9 
0055f953  mov dword ptr [ebp - 0xa8], 0x80020004 
0055f95d  mov dword ptr [ebp - 0xb0], 0xa 
0055f967  mov dword ptr [ebp - 0x98], 8 
0055f971  mov dword ptr [ebp - 0xa0], 2 
0055f97b  mov ecx, dword ptr [ebx] 
0055f97d  push ebx 
0055f97e  call dword ptr [ecx + 0x2c] 
0055f981  test eax, eax 
0055f983  jge 0x55f994 
0055f985  push 0x2c 
0055f987  push 0x40c928 
0055f98c  push ebx 
0055f98d  push eax 
0055f98e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055f994  mov eax, dword ptr [ebp - 0x68] 
0055f997  push eax 
0055f998  lea ecx, [ebp - 0x48] 
0055f99b  push ecx 
0055f99c  mov dword ptr [ebp - 0x68], 0 
0055f9a3  call dword ptr [0x5ea478] __vbaVarSetObj
0055f9a9  lea edx, [ebp - 0x50] 
0055f9ac  push edx 
0055f9ad  lea eax, [ebp - 0x4c] 
0055f9b0  push eax 
0055f9b1  push 2 
0055f9b3  call dword ptr [0x5ea484] __vbaFreeStrList
0055f9b9  add esp, 0xc 
0055f9bc  lea ecx, [ebp - 0x64] 
0055f9bf  push ecx 
0055f9c0  lea edx, [ebp - 0x60] 
0055f9c3  push edx 
0055f9c4  push 2 
0055f9c6  call dword ptr [0x5ea300] __vbaFreeObjList
0055f9cc  add esp, 0xc 
0055f9cf  lea eax, [ebp - 0xc0] 
0055f9d5  push eax 
0055f9d6  lea ecx, [ebp - 0xb0] 
0055f9dc  push ecx 
0055f9dd  lea edx, [ebp - 0xa0] 
0055f9e3  push edx 
0055f9e4  lea eax, [ebp - 0x90] 
0055f9ea  push eax 
0055f9eb  lea ecx, [ebp - 0x80] 
0055f9ee  push ecx 
0055f9ef  push 5 
0055f9f1  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055f9f7  mov ebx, dword ptr [0x5ea3fc] 
0055f9fd  add esp, 0x18 
0055fa00  mov ecx, 9 
0055fa05  call ebx 
0055fa07  mov ecx, 1 
0055fa0c  mov byte ptr [ebp - 0x150], al 
0055fa12  call ebx 
0055fa14  mov byte ptr [esi + 0x3c], al 
0055fa17  mov al, byte ptr [esi + 0x3c] 
0055fa1a  mov dl, byte ptr [ebp - 0x150] 
0055fa20  cmp al, dl 
0055fa22  mov eax, dword ptr [0x5e136c] 
0055fa27  ja 0x55fc39 
0055fa2d  test eax, eax 
0055fa2f  jne 0x55fa41 
0055fa31  push 0x5e136c 
0055fa36  push 0x40c8e8 
0055fa3b  call dword ptr [0x5ea460] __vbaNew2
0055fa41  mov eax, dword ptr [0x5e136c] 
0055fa46  xor ecx, ecx 
0055fa48  mov cx, word ptr [0x5e0088] 
0055fa4f  push 0x40c93c 
0055fa54  mov dword ptr [ebp - 0xfc], eax 
0055fa5a  push ecx 
0055fa5b  call dword ptr [0x5ea2b8] __vbaStrI2
0055fa61  mov ebx, dword ptr [0x5ea4e8] 
0055fa67  mov edx, eax 
0055fa69  lea ecx, [ebp - 0x4c] 
0055fa6c  call ebx 
0055fa6e  push eax 
0055fa6f  call dword ptr [0x5ea318] __vbaStrCat
0055fa75  mov edx, eax 
0055fa77  lea ecx, [ebp - 0x50] 
0055fa7a  call ebx 
0055fa7c  push eax 
0055fa7d  push 0x40e6f4 
0055fa82  call dword ptr [0x5ea318] __vbaStrCat
0055fa88  mov edx, eax 
0055fa8a  lea ecx, [ebp - 0x54] 
0055fa8d  call ebx 
0055fa8f  xor edx, edx 
0055fa91  mov dl, byte ptr [esi + 0x3c] 
0055fa94  push eax 
0055fa95  push edx 
0055fa96  call dword ptr [0x5ea410] __vbaStrUI1
0055fa9c  mov edx, eax 
0055fa9e  lea ecx, [ebp - 0x58] 
0055faa1  call ebx 
0055faa3  push eax 
0055faa4  call dword ptr [0x5ea318] __vbaStrCat
0055faaa  lea ecx, [ebp - 0x5c] 
0055faad  mov dword ptr [ebp - 0x78], eax 
0055fab0  mov eax, dword ptr [ebp - 0xfc] 
0055fab6  push ecx 
0055fab7  lea edx, [ebp - 0x34] 
0055faba  mov dword ptr [ebp - 0x80], 8 
0055fac1  mov ebx, dword ptr [eax] 
0055fac3  push edx 
0055fac4  call dword ptr [0x5ea450] __vbaI2Var
0055faca  mov ecx, dword ptr [ebp - 0x80] 
0055facd  mov edx, dword ptr [ebp - 0x7c] 
0055fad0  mov dword ptr [ebp - 0x468], ebx 
0055fad6  mov ebx, dword ptr [ebp - 0xfc] 
0055fadc  push eax 
0055fadd  sub esp, 0x10 
0055fae0  mov eax, esp 
0055fae2  mov dword ptr [eax], ecx 
0055fae4  mov ecx, dword ptr [ebp - 0x78] 
0055fae7  mov dword ptr [eax + 4], edx 
0055faea  mov edx, dword ptr [ebp - 0x74] 
0055faed  mov dword ptr [eax + 8], ecx 
0055faf0  mov dword ptr [eax + 0xc], edx 
0055faf3  mov eax, dword ptr [ebp - 0x468] 
0055faf9  push ebx 
0055fafa  call dword ptr [eax + 0x34] 
0055fafd  test eax, eax 
0055faff  jge 0x55fb10 
0055fb01  push 0x34 
0055fb03  push 0x40c8d8 
0055fb08  push ebx 
0055fb09  push eax 
0055fb0a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055fb10  mov ecx, dword ptr [esi] 
0055fb12  push 0x40c928 
0055fb17  push 0 
0055fb19  push 4 
0055fb1b  push esi 
0055fb1c  call dword ptr [ecx + 0x3a8] 
0055fb22  push eax 
0055fb23  lea edx, [ebp - 0x60] 
0055fb26  push edx 
0055fb27  call edi 
0055fb29  push eax 
0055fb2a  lea eax, [ebp - 0x90] 
0055fb30  push eax 
0055fb31  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055fb37  add esp, 0x10 
0055fb3a  push eax 
0055fb3b  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055fb41  push eax 
0055fb42  lea ecx, [ebp - 0x64] 
0055fb45  push ecx 
0055fb46  call edi 
0055fb48  mov ebx, eax 
0055fb4a  mov eax, dword ptr [ebp - 0x5c] 
0055fb4d  mov dword ptr [ebp - 0xa8], eax 
0055fb53  lea eax, [esi + 0x3c] 
0055fb56  mov dword ptr [ebp - 0xc8], eax 
0055fb5c  lea eax, [ebp - 0x68] 
0055fb5f  push eax 
0055fb60  lea ecx, [ebp - 0xb0] 
0055fb66  push ecx 
0055fb67  lea eax, [ebp - 0xa0] 
0055fb6d  push eax 
0055fb6e  lea ecx, [ebp - 0xd0] 
0055fb74  push ecx 
0055fb75  mov dword ptr [ebp - 0x5c], 0 
0055fb7c  mov dword ptr [ebp - 0xb0], 9 
0055fb86  mov dword ptr [ebp - 0x98], 0x80020004 
0055fb90  mov dword ptr [ebp - 0xa0], 0xa 
0055fb9a  mov dword ptr [ebp - 0xd0], 0x4011 
0055fba4  mov edx, dword ptr [ebx] 
0055fba6  push ebx 
0055fba7  call dword ptr [edx + 0x2c] 
0055fbaa  test eax, eax 
0055fbac  jge 0x55fbbd 
0055fbae  push 0x2c 
0055fbb0  push 0x40c928 
0055fbb5  push ebx 
0055fbb6  push eax 
0055fbb7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055fbbd  mov eax, dword ptr [ebp - 0x68] 
0055fbc0  push eax 
0055fbc1  lea edx, [ebp - 0x48] 
0055fbc4  push edx 
0055fbc5  mov dword ptr [ebp - 0x68], 0 
0055fbcc  call dword ptr [0x5ea478] __vbaVarSetObj
0055fbd2  lea eax, [ebp - 0x58] 
0055fbd5  push eax 
0055fbd6  lea ecx, [ebp - 0x54] 
0055fbd9  push ecx 
0055fbda  lea edx, [ebp - 0x50] 
0055fbdd  push edx 
0055fbde  lea eax, [ebp - 0x4c] 
0055fbe1  push eax 
0055fbe2  push 4 
0055fbe4  call dword ptr [0x5ea484] __vbaFreeStrList
0055fbea  add esp, 0x14 
0055fbed  lea ecx, [ebp - 0x64] 
0055fbf0  push ecx 
0055fbf1  lea edx, [ebp - 0x60] 
0055fbf4  push edx 
0055fbf5  push 2 
0055fbf7  call dword ptr [0x5ea300] __vbaFreeObjList
0055fbfd  add esp, 0xc 
0055fc00  lea eax, [ebp - 0xb0] 
0055fc06  push eax 
0055fc07  lea ecx, [ebp - 0xa0] 
0055fc0d  push ecx 
0055fc0e  lea edx, [ebp - 0x90] 
0055fc14  push edx 
0055fc15  lea eax, [ebp - 0x80] 
0055fc18  push eax 
0055fc19  push 4 
0055fc1b  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055fc21  mov cl, byte ptr [esi + 0x3c] 
0055fc24  mov al, 1 
0055fc26  add esp, 0x14 
0055fc29  add cl, al 
0055fc2b  jb 0x563e87 
0055fc31  mov byte ptr [esi + 0x3c], cl 
0055fc34  jmp 0x55fa17 
0055fc39  test eax, eax 
0055fc3b  jne 0x55fc4d 
0055fc3d  push 0x5e136c 
0055fc42  push 0x40c8e8 
0055fc47  call dword ptr [0x5ea460] __vbaNew2
0055fc4d  mov ebx, dword ptr [0x5e136c] 
0055fc53  xor edx, edx 
0055fc55  mov dx, word ptr [0x5e0088] 
0055fc5c  push 0x40e3e0 
0055fc61  mov dword ptr [ebp - 0xfc], ebx 
0055fc67  push edx 
0055fc68  call dword ptr [0x5ea2b8] __vbaStrI2
0055fc6e  mov edx, eax 
0055fc70  lea ecx, [ebp - 0x4c] 
0055fc73  call dword ptr [0x5ea4e8] __vbaStrMove
0055fc79  push eax 
0055fc7a  call dword ptr [0x5ea318] __vbaStrCat
0055fc80  mov edx, eax 
0055fc82  lea ecx, [ebp - 0x50] 
0055fc85  call dword ptr [0x5ea4e8] __vbaStrMove
0055fc8b  push eax 
0055fc8c  push 0x40e70c 
0055fc91  call dword ptr [0x5ea318] __vbaStrCat
0055fc97  mov dword ptr [ebp - 0x78], eax 
0055fc9a  lea eax, [ebp - 0x5c] 
0055fc9d  push eax 
0055fc9e  lea ecx, [ebp - 0x34] 
0055fca1  mov dword ptr [ebp - 0x80], 8 
0055fca8  mov ebx, dword ptr [ebx] 
0055fcaa  push ecx 
0055fcab  call dword ptr [0x5ea450] __vbaI2Var
0055fcb1  mov ecx, dword ptr [ebp - 0x7c] 
0055fcb4  mov dword ptr [ebp - 0x46c], ebx 
0055fcba  mov ebx, dword ptr [ebp - 0xfc] 
0055fcc0  push eax 
0055fcc1  mov eax, dword ptr [ebp - 0x80] 
0055fcc4  sub esp, 0x10 
0055fcc7  mov edx, esp 
0055fcc9  mov dword ptr [edx], eax 
0055fccb  mov eax, dword ptr [ebp - 0x78] 
0055fcce  mov dword ptr [edx + 4], ecx 
0055fcd1  mov ecx, dword ptr [ebp - 0x74] 
0055fcd4  mov dword ptr [edx + 8], eax 
0055fcd7  mov dword ptr [edx + 0xc], ecx 
0055fcda  mov edx, dword ptr [ebp - 0x46c] 
0055fce0  push ebx 
0055fce1  call dword ptr [edx + 0x34] 
0055fce4  test eax, eax 
0055fce6  jge 0x55fcf7 
0055fce8  push 0x34 
0055fcea  push 0x40c8d8 
0055fcef  push ebx 
0055fcf0  push eax 
0055fcf1  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055fcf7  mov eax, dword ptr [esi] 
0055fcf9  push 0x40c928 
0055fcfe  push 0 
0055fd00  push 4 
0055fd02  push esi 
0055fd03  call dword ptr [eax + 0x3a8] 
0055fd09  push eax 
0055fd0a  lea ecx, [ebp - 0x60] 
0055fd0d  push ecx 
0055fd0e  call edi 
0055fd10  push eax 
0055fd11  lea edx, [ebp - 0x90] 
0055fd17  push edx 
0055fd18  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055fd1e  add esp, 0x10 
0055fd21  push eax 
0055fd22  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055fd28  push eax 
0055fd29  lea eax, [ebp - 0x64] 
0055fd2c  push eax 
0055fd2d  call edi 
0055fd2f  mov ebx, eax 
0055fd31  mov eax, dword ptr [ebp - 0x5c] 
0055fd34  mov dword ptr [ebp - 0xb8], eax 
0055fd3a  mov eax, 0xa 
0055fd3f  mov dword ptr [ebp - 0xb0], eax 
0055fd45  mov dword ptr [ebp - 0x98], eax 
0055fd4b  lea edx, [ebp - 0x68] 
0055fd4e  push edx 
0055fd4f  lea eax, [ebp - 0xc0] 
0055fd55  push eax 
0055fd56  lea edx, [ebp - 0xb0] 
0055fd5c  push edx 
0055fd5d  lea eax, [ebp - 0xa0] 
0055fd63  push eax 
0055fd64  mov dword ptr [ebp - 0x5c], 0 
0055fd6b  mov dword ptr [ebp - 0xc0], 9 
0055fd75  mov dword ptr [ebp - 0xa8], 0x80020004 
0055fd7f  mov dword ptr [ebp - 0xa0], 2 
0055fd89  mov ecx, dword ptr [ebx] 
0055fd8b  push ebx 
0055fd8c  call dword ptr [ecx + 0x2c] 
0055fd8f  test eax, eax 
0055fd91  jge 0x55fda2 
0055fd93  push 0x2c 
0055fd95  push 0x40c928 
0055fd9a  push ebx 
0055fd9b  push eax 
0055fd9c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055fda2  mov eax, dword ptr [ebp - 0x68] 
0055fda5  push eax 
0055fda6  lea ecx, [ebp - 0x48] 
0055fda9  push ecx 
0055fdaa  mov dword ptr [ebp - 0x68], 0 
0055fdb1  call dword ptr [0x5ea478] __vbaVarSetObj
0055fdb7  lea edx, [ebp - 0x50] 
0055fdba  push edx 
0055fdbb  lea eax, [ebp - 0x4c] 
0055fdbe  push eax 
0055fdbf  push 2 
0055fdc1  call dword ptr [0x5ea484] __vbaFreeStrList
0055fdc7  add esp, 0xc 
0055fdca  lea ecx, [ebp - 0x64] 
0055fdcd  push ecx 
0055fdce  lea edx, [ebp - 0x60] 
0055fdd1  push edx 
0055fdd2  push 2 
0055fdd4  call dword ptr [0x5ea300] __vbaFreeObjList
0055fdda  add esp, 0xc 
0055fddd  lea eax, [ebp - 0xc0] 
0055fde3  push eax 
0055fde4  lea ecx, [ebp - 0xb0] 
0055fdea  push ecx 
0055fdeb  lea edx, [ebp - 0xa0] 
0055fdf1  push edx 
0055fdf2  lea eax, [ebp - 0x90] 
0055fdf8  push eax 
0055fdf9  lea ecx, [ebp - 0x80] 
0055fdfc  push ecx 
0055fdfd  push 5 
0055fdff  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055fe05  mov eax, dword ptr [0x5e136c] 
0055fe0a  add esp, 0x18 
0055fe0d  test eax, eax 
0055fe0f  jne 0x55fe21 
0055fe11  push 0x5e136c 
0055fe16  push 0x40c8e8 
0055fe1b  call dword ptr [0x5ea460] __vbaNew2
0055fe21  mov ebx, dword ptr [0x5e136c] 
0055fe27  xor edx, edx 
0055fe29  mov dx, word ptr [0x5e0088] 
0055fe30  push 0x40e3e0 
0055fe35  mov dword ptr [ebp - 0xfc], ebx 
0055fe3b  push edx 
0055fe3c  call dword ptr [0x5ea2b8] __vbaStrI2
0055fe42  mov edx, eax 
0055fe44  lea ecx, [ebp - 0x4c] 
0055fe47  call dword ptr [0x5ea4e8] __vbaStrMove
0055fe4d  push eax 
0055fe4e  call dword ptr [0x5ea318] __vbaStrCat
0055fe54  mov edx, eax 
0055fe56  lea ecx, [ebp - 0x50] 
0055fe59  call dword ptr [0x5ea4e8] __vbaStrMove
0055fe5f  push eax 
0055fe60  push 0x40e728 
0055fe65  call dword ptr [0x5ea318] __vbaStrCat
0055fe6b  mov dword ptr [ebp - 0x78], eax 
0055fe6e  lea eax, [ebp - 0x5c] 
0055fe71  push eax 
0055fe72  lea ecx, [ebp - 0x34] 
0055fe75  mov dword ptr [ebp - 0x80], 8 
0055fe7c  mov ebx, dword ptr [ebx] 
0055fe7e  push ecx 
0055fe7f  call dword ptr [0x5ea450] __vbaI2Var
0055fe85  mov ecx, dword ptr [ebp - 0x7c] 
0055fe88  mov dword ptr [ebp - 0x470], ebx 
0055fe8e  mov ebx, dword ptr [ebp - 0xfc] 
0055fe94  push eax 
0055fe95  mov eax, dword ptr [ebp - 0x80] 
0055fe98  sub esp, 0x10 
0055fe9b  mov edx, esp 
0055fe9d  mov dword ptr [edx], eax 
0055fe9f  mov eax, dword ptr [ebp - 0x78] 
0055fea2  mov dword ptr [edx + 4], ecx 
0055fea5  mov ecx, dword ptr [ebp - 0x74] 
0055fea8  mov dword ptr [edx + 8], eax 
0055feab  mov dword ptr [edx + 0xc], ecx 
0055feae  mov edx, dword ptr [ebp - 0x470] 
0055feb4  push ebx 
0055feb5  call dword ptr [edx + 0x34] 
0055feb8  test eax, eax 
0055feba  jge 0x55fecb 
0055febc  push 0x34 
0055febe  push 0x40c8d8 
0055fec3  push ebx 
0055fec4  push eax 
0055fec5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055fecb  mov eax, dword ptr [esi] 
0055fecd  push 0x40c928 
0055fed2  push 0 
0055fed4  push 4 
0055fed6  push esi 
0055fed7  call dword ptr [eax + 0x3a8] 
0055fedd  push eax 
0055fede  lea ecx, [ebp - 0x60] 
0055fee1  push ecx 
0055fee2  call edi 
0055fee4  push eax 
0055fee5  lea edx, [ebp - 0x90] 
0055feeb  push edx 
0055feec  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055fef2  add esp, 0x10 
0055fef5  push eax 
0055fef6  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055fefc  push eax 
0055fefd  lea eax, [ebp - 0x64] 
0055ff00  push eax 
0055ff01  call edi 
0055ff03  mov ebx, eax 
0055ff05  mov eax, dword ptr [ebp - 0x5c] 
0055ff08  mov dword ptr [ebp - 0xb8], eax 
0055ff0e  lea edx, [ebp - 0x68] 
0055ff11  push edx 
0055ff12  lea eax, [ebp - 0xc0] 
0055ff18  push eax 
0055ff19  lea edx, [ebp - 0xb0] 
0055ff1f  push edx 
0055ff20  lea eax, [ebp - 0xa0] 
0055ff26  push eax 
0055ff27  mov dword ptr [ebp - 0x5c], 0 
0055ff2e  mov dword ptr [ebp - 0xc0], 9 
0055ff38  mov dword ptr [ebp - 0xa8], 0x80020004 
0055ff42  mov dword ptr [ebp - 0xb0], 0xa 
0055ff4c  mov dword ptr [ebp - 0x98], 0xb 
0055ff56  mov dword ptr [ebp - 0xa0], 2 
0055ff60  mov ecx, dword ptr [ebx] 
0055ff62  push ebx 
0055ff63  call dword ptr [ecx + 0x2c] 
0055ff66  test eax, eax 
0055ff68  jge 0x55ff79 
0055ff6a  push 0x2c 
0055ff6c  push 0x40c928 
0055ff71  push ebx 
0055ff72  push eax 
0055ff73  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055ff79  mov eax, dword ptr [ebp - 0x68] 
0055ff7c  push eax 
0055ff7d  lea ecx, [ebp - 0x48] 
0055ff80  push ecx 
0055ff81  mov dword ptr [ebp - 0x68], 0 
0055ff88  call dword ptr [0x5ea478] __vbaVarSetObj
0055ff8e  lea edx, [ebp - 0x50] 
0055ff91  push edx 
0055ff92  lea eax, [ebp - 0x4c] 
0055ff95  push eax 
0055ff96  push 2 
0055ff98  call dword ptr [0x5ea484] __vbaFreeStrList
0055ff9e  add esp, 0xc 
0055ffa1  lea ecx, [ebp - 0x64] 
0055ffa4  push ecx 
0055ffa5  lea edx, [ebp - 0x60] 
0055ffa8  push edx 
0055ffa9  push 2 
0055ffab  call dword ptr [0x5ea300] __vbaFreeObjList
0055ffb1  add esp, 0xc 
0055ffb4  lea eax, [ebp - 0xc0] 
0055ffba  push eax 
0055ffbb  lea ecx, [ebp - 0xb0] 
0055ffc1  push ecx 
0055ffc2  lea edx, [ebp - 0xa0] 
0055ffc8  push edx 
0055ffc9  lea eax, [ebp - 0x90] 
0055ffcf  push eax 
0055ffd0  lea ecx, [ebp - 0x80] 
0055ffd3  push ecx 
0055ffd4  push 5 
0055ffd6  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055ffdc  mov eax, dword ptr [0x5e136c] 
0055ffe1  add esp, 0x18 
0055ffe4  test eax, eax 
0055ffe6  jne 0x55fff8 
0055ffe8  push 0x5e136c 
0055ffed  push 0x40c8e8 
0055fff2  call dword ptr [0x5ea460] __vbaNew2
0055fff8  mov ebx, dword ptr [0x5e136c] 
0055fffe  xor edx, edx 
00560000  mov dx, word ptr [0x5e0088] 
00560007  push 0x40e428 
0056000c  mov dword ptr [ebp - 0xfc], ebx 
00560012  push edx 
00560013  call dword ptr [0x5ea2b8] __vbaStrI2
00560019  mov edx, eax 
0056001b  lea ecx, [ebp - 0x4c] 
0056001e  call dword ptr [0x5ea4e8] __vbaStrMove
00560024  push eax 
00560025  call dword ptr [0x5ea318] __vbaStrCat
0056002b  mov edx, eax 
0056002d  lea ecx, [ebp - 0x50] 
00560030  call dword ptr [0x5ea4e8] __vbaStrMove
00560036  push eax 
00560037  push 0x40e740 
0056003c  call dword ptr [0x5ea318] __vbaStrCat
00560042  mov dword ptr [ebp - 0x78], eax 
00560045  lea eax, [ebp - 0x5c] 
00560048  push eax 
00560049  lea ecx, [ebp - 0x34] 
0056004c  mov dword ptr [ebp - 0x80], 8 
00560053  mov ebx, dword ptr [ebx] 
00560055  push ecx 
00560056  call dword ptr [0x5ea450] __vbaI2Var
0056005c  mov ecx, dword ptr [ebp - 0x7c] 
0056005f  mov dword ptr [ebp - 0x474], ebx 
00560065  mov ebx, dword ptr [ebp - 0xfc] 
0056006b  push eax 
0056006c  mov eax, dword ptr [ebp - 0x80] 
0056006f  sub esp, 0x10 
00560072  mov edx, esp 
00560074  mov dword ptr [edx], eax 
00560076  mov eax, dword ptr [ebp - 0x78] 
00560079  mov dword ptr [edx + 4], ecx 
0056007c  mov ecx, dword ptr [ebp - 0x74] 
0056007f  mov dword ptr [edx + 8], eax 
00560082  mov dword ptr [edx + 0xc], ecx 
00560085  mov edx, dword ptr [ebp - 0x474] 
0056008b  push ebx 
0056008c  call dword ptr [edx + 0x34] 
0056008f  test eax, eax 
00560091  jge 0x5600a2 
00560093  push 0x34 
00560095  push 0x40c8d8 
0056009a  push ebx 
0056009b  push eax 
0056009c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005600a2  mov eax, dword ptr [esi] 
005600a4  push 0x40c928 
005600a9  push 0 
005600ab  push 4 
005600ad  push esi 
005600ae  call dword ptr [eax + 0x3a8] 
005600b4  push eax 
005600b5  lea ecx, [ebp - 0x60] 
005600b8  push ecx 
005600b9  call edi 
005600bb  push eax 
005600bc  lea edx, [ebp - 0x90] 
005600c2  push edx 
005600c3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005600c9  add esp, 0x10 
005600cc  push eax 
005600cd  call dword ptr [0x5ea3d4] __vbaCastObjVar
005600d3  push eax 
005600d4  lea eax, [ebp - 0x64] 
005600d7  push eax 
005600d8  call edi 
005600da  mov ebx, eax 
005600dc  mov eax, dword ptr [ebp - 0x5c] 
005600df  mov dword ptr [ebp - 0xb8], eax 
005600e5  lea edx, [ebp - 0x68] 
005600e8  push edx 
005600e9  lea eax, [ebp - 0xc0] 
005600ef  push eax 
005600f0  lea edx, [ebp - 0xb0] 
005600f6  push edx 
005600f7  lea eax, [ebp - 0xa0] 
005600fd  push eax 
005600fe  mov dword ptr [ebp - 0x5c], 0 
00560105  mov dword ptr [ebp - 0xc0], 9 
0056010f  mov dword ptr [ebp - 0xa8], 0x80020004 
00560119  mov dword ptr [ebp - 0xb0], 0xa 
00560123  mov dword ptr [ebp - 0x98], 0xc 
0056012d  mov dword ptr [ebp - 0xa0], 2 
00560137  mov ecx, dword ptr [ebx] 
00560139  push ebx 
0056013a  call dword ptr [ecx + 0x2c] 
0056013d  test eax, eax 
0056013f  jge 0x560150 
00560141  push 0x2c 
00560143  push 0x40c928 
00560148  push ebx 
00560149  push eax 
0056014a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00560150  mov eax, dword ptr [ebp - 0x68] 
00560153  push eax 
00560154  lea ecx, [ebp - 0x48] 
00560157  push ecx 
00560158  mov dword ptr [ebp - 0x68], 0 
0056015f  call dword ptr [0x5ea478] __vbaVarSetObj
00560165  lea edx, [ebp - 0x50] 
00560168  push edx 
00560169  lea eax, [ebp - 0x4c] 
0056016c  push eax 
0056016d  push 2 
0056016f  call dword ptr [0x5ea484] __vbaFreeStrList
00560175  add esp, 0xc 
00560178  lea ecx, [ebp - 0x64] 
0056017b  push ecx 
0056017c  lea edx, [ebp - 0x60] 
0056017f  push edx 
00560180  push 2 
00560182  call dword ptr [0x5ea300] __vbaFreeObjList
00560188  add esp, 0xc 
0056018b  lea eax, [ebp - 0xc0] 
00560191  push eax 
00560192  lea ecx, [ebp - 0xb0] 
00560198  push ecx 
00560199  lea edx, [ebp - 0xa0] 
0056019f  push edx 
005601a0  lea eax, [ebp - 0x90] 
005601a6  push eax 
005601a7  lea ecx, [ebp - 0x80] 
005601aa  push ecx 
005601ab  push 5 
005601ad  call dword ptr [0x5ea2f0] __vbaFreeVarList
005601b3  mov ebx, dword ptr [0x5ea3fc] 
005601b9  add esp, 0x18 
005601bc  mov ecx, 0x11 
005601c1  call ebx 
005601c3  mov ecx, 1 
005601c8  mov byte ptr [ebp - 0x158], al 
005601ce  call ebx 
005601d0  mov byte ptr [esi + 0x3c], al 
005601d3  mov al, byte ptr [esi + 0x3c] 
005601d6  mov dl, byte ptr [ebp - 0x158] 
005601dc  cmp al, dl 
005601de  mov eax, dword ptr [0x5e136c] 
005601e3  ja 0x5603f5 
005601e9  test eax, eax 
005601eb  jne 0x5601fd 
005601ed  push 0x5e136c 
005601f2  push 0x40c8e8 
005601f7  call dword ptr [0x5ea460] __vbaNew2
005601fd  mov eax, dword ptr [0x5e136c] 
00560202  xor ecx, ecx 
00560204  mov cx, word ptr [0x5e0088] 
0056020b  push 0x40c93c 
00560210  mov dword ptr [ebp - 0xfc], eax 
00560216  push ecx 
00560217  call dword ptr [0x5ea2b8] __vbaStrI2
0056021d  mov ebx, dword ptr [0x5ea4e8] 
00560223  mov edx, eax 
00560225  lea ecx, [ebp - 0x4c] 
00560228  call ebx 
0056022a  push eax 
0056022b  call dword ptr [0x5ea318] __vbaStrCat
00560231  mov edx, eax 
00560233  lea ecx, [ebp - 0x50] 
00560236  call ebx 
00560238  push eax 
00560239  push 0x40e754 
0056023e  call dword ptr [0x5ea318] __vbaStrCat
00560244  mov edx, eax 
00560246  lea ecx, [ebp - 0x54] 
00560249  call ebx 
0056024b  xor edx, edx 
0056024d  mov dl, byte ptr [esi + 0x3c] 
00560250  push eax 
00560251  push edx 
00560252  call dword ptr [0x5ea410] __vbaStrUI1
00560258  mov edx, eax 
0056025a  lea ecx, [ebp - 0x58] 
0056025d  call ebx 
0056025f  push eax 
00560260  call dword ptr [0x5ea318] __vbaStrCat
00560266  lea ecx, [ebp - 0x5c] 
00560269  mov dword ptr [ebp - 0x78], eax 
0056026c  mov eax, dword ptr [ebp - 0xfc] 
00560272  push ecx 
00560273  lea edx, [ebp - 0x34] 
00560276  mov dword ptr [ebp - 0x80], 8 
0056027d  mov ebx, dword ptr [eax] 
0056027f  push edx 
00560280  call dword ptr [0x5ea450] __vbaI2Var
00560286  mov ecx, dword ptr [ebp - 0x80] 
00560289  mov edx, dword ptr [ebp - 0x7c] 
0056028c  mov dword ptr [ebp - 0x478], ebx 
00560292  mov ebx, dword ptr [ebp - 0xfc] 
00560298  push eax 
00560299  sub esp, 0x10 
0056029c  mov eax, esp 
0056029e  mov dword ptr [eax], ecx 
005602a0  mov ecx, dword ptr [ebp - 0x78] 
005602a3  mov dword ptr [eax + 4], edx 
005602a6  mov edx, dword ptr [ebp - 0x74] 
005602a9  mov dword ptr [eax + 8], ecx 
005602ac  mov dword ptr [eax + 0xc], edx 
005602af  mov eax, dword ptr [ebp - 0x478] 
005602b5  push ebx 
005602b6  call dword ptr [eax + 0x34] 
005602b9  test eax, eax 
005602bb  jge 0x5602cc 
005602bd  push 0x34 
005602bf  push 0x40c8d8 
005602c4  push ebx 
005602c5  push eax 
005602c6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005602cc  mov ecx, dword ptr [esi] 
005602ce  push 0x40c928 
005602d3  push 0 
005602d5  push 4 
005602d7  push esi 
005602d8  call dword ptr [ecx + 0x3d8] 
005602de  push eax 
005602df  lea edx, [ebp - 0x60] 
005602e2  push edx 
005602e3  call edi 
005602e5  push eax 
005602e6  lea eax, [ebp - 0x90] 
005602ec  push eax 
005602ed  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005602f3  add esp, 0x10 
005602f6  push eax 
005602f7  call dword ptr [0x5ea3d4] __vbaCastObjVar
005602fd  push eax 
005602fe  lea ecx, [ebp - 0x64] 
00560301  push ecx 
00560302  call edi 
00560304  mov ebx, eax 
00560306  mov eax, dword ptr [ebp - 0x5c] 
00560309  mov dword ptr [ebp - 0xa8], eax 
0056030f  lea eax, [esi + 0x3c] 
00560312  mov dword ptr [ebp - 0xc8], eax 
00560318  lea eax, [ebp - 0x68] 
0056031b  push eax 
0056031c  lea ecx, [ebp - 0xb0] 
00560322  push ecx 
00560323  lea eax, [ebp - 0xa0] 
00560329  push eax 
0056032a  lea ecx, [ebp - 0xd0] 
00560330  push ecx 
00560331  mov dword ptr [ebp - 0x5c], 0 
00560338  mov dword ptr [ebp - 0xb0], 9 
00560342  mov dword ptr [ebp - 0x98], 0x80020004 
0056034c  mov dword ptr [ebp - 0xa0], 0xa 
00560356  mov dword ptr [ebp - 0xd0], 0x4011 
00560360  mov edx, dword ptr [ebx] 
00560362  push ebx 
00560363  call dword ptr [edx + 0x2c] 
00560366  test eax, eax 
00560368  jge 0x560379 
0056036a  push 0x2c 
0056036c  push 0x40c928 
00560371  push ebx 
00560372  push eax 
00560373  call dword ptr [0x5ea324] __vbaHresultCheckObj
00560379  mov eax, dword ptr [ebp - 0x68] 
0056037c  push eax 
0056037d  lea edx, [ebp - 0x48] 
00560380  push edx 
00560381  mov dword ptr [ebp - 0x68], 0 
00560388  call dword ptr [0x5ea478] __vbaVarSetObj
0056038e  lea eax, [ebp - 0x58] 
00560391  push eax 
00560392  lea ecx, [ebp - 0x54] 
00560395  push ecx 
00560396  lea edx, [ebp - 0x50] 
00560399  push edx 
0056039a  lea eax, [ebp - 0x4c] 
0056039d  push eax 
0056039e  push 4 
005603a0  call dword ptr [0x5ea484] __vbaFreeStrList
005603a6  add esp, 0x14 
005603a9  lea ecx, [ebp - 0x64] 
005603ac  push ecx 
005603ad  lea edx, [ebp - 0x60] 
005603b0  push edx 
005603b1  push 2 
005603b3  call dword ptr [0x5ea300] __vbaFreeObjList
005603b9  add esp, 0xc 
005603bc  lea eax, [ebp - 0xb0] 
005603c2  push eax 
005603c3  lea ecx, [ebp - 0xa0] 
005603c9  push ecx 
005603ca  lea edx, [ebp - 0x90] 
005603d0  push edx 
005603d1  lea eax, [ebp - 0x80] 
005603d4  push eax 
005603d5  push 4 
005603d7  call dword ptr [0x5ea2f0] __vbaFreeVarList
005603dd  mov cl, byte ptr [esi + 0x3c] 
005603e0  mov al, 1 
005603e2  add esp, 0x14 
005603e5  add cl, al 
005603e7  jb 0x563e87 
005603ed  mov byte ptr [esi + 0x3c], cl 
005603f0  jmp 0x5601d3 
005603f5  test eax, eax 
005603f7  jne 0x560409 
005603f9  push 0x5e136c 
005603fe  push 0x40c8e8 
00560403  call dword ptr [0x5ea460] __vbaNew2
00560409  mov ebx, dword ptr [0x5e136c] 
0056040f  xor edx, edx 
00560411  mov dx, word ptr [0x5e0088] 
00560418  push 0x40e428 
0056041d  mov dword ptr [ebp - 0xfc], ebx 
00560423  push edx 
00560424  call dword ptr [0x5ea2b8] __vbaStrI2
0056042a  mov edx, eax 
0056042c  lea ecx, [ebp - 0x4c] 
0056042f  call dword ptr [0x5ea4e8] __vbaStrMove
00560435  push eax 
00560436  call dword ptr [0x5ea318] __vbaStrCat
0056043c  mov edx, eax 
0056043e  lea ecx, [ebp - 0x50] 
00560441  call dword ptr [0x5ea4e8] __vbaStrMove
00560447  push eax 
00560448  push 0x40e768 
0056044d  call dword ptr [0x5ea318] __vbaStrCat
00560453  mov dword ptr [ebp - 0x78], eax 
00560456  lea eax, [ebp - 0x5c] 
00560459  push eax 
0056045a  lea ecx, [ebp - 0x34] 
0056045d  mov dword ptr [ebp - 0x80], 8 
00560464  mov ebx, dword ptr [ebx] 
00560466  push ecx 
00560467  call dword ptr [0x5ea450] __vbaI2Var
0056046d  mov ecx, dword ptr [ebp - 0x7c] 
00560470  mov dword ptr [ebp - 0x47c], ebx 
00560476  mov ebx, dword ptr [ebp - 0xfc] 
0056047c  push eax 
0056047d  mov eax, dword ptr [ebp - 0x80] 
00560480  sub esp, 0x10 
00560483  mov edx, esp 
00560485  mov dword ptr [edx], eax 
00560487  mov eax, dword ptr [ebp - 0x78] 
0056048a  mov dword ptr [edx + 4], ecx 
0056048d  mov ecx, dword ptr [ebp - 0x74] 
00560490  mov dword ptr [edx + 8], eax 
00560493  mov dword ptr [edx + 0xc], ecx 
00560496  mov edx, dword ptr [ebp - 0x47c] 
0056049c  push ebx 
0056049d  call dword ptr [edx + 0x34] 
005604a0  test eax, eax 
005604a2  jge 0x5604b3 
005604a4  push 0x34 
005604a6  push 0x40c8d8 
005604ab  push ebx 
005604ac  push eax 
005604ad  call dword ptr [0x5ea324] __vbaHresultCheckObj
005604b3  mov eax, dword ptr [esi] 
005604b5  push 0x40c928 
005604ba  push 0 
005604bc  push 4 
005604be  push esi 
005604bf  call dword ptr [eax + 0x3d8] 
005604c5  push eax 
005604c6  lea ecx, [ebp - 0x60] 
005604c9  push ecx 
005604ca  call edi 
005604cc  push eax 
005604cd  lea edx, [ebp - 0x90] 
005604d3  push edx 
005604d4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005604da  add esp, 0x10 
005604dd  push eax 
005604de  call dword ptr [0x5ea3d4] __vbaCastObjVar
005604e4  push eax 
005604e5  lea eax, [ebp - 0x64] 
005604e8  push eax 
005604e9  call edi 
005604eb  mov ebx, eax 
005604ed  mov eax, dword ptr [ebp - 0x5c] 
005604f0  mov dword ptr [ebp - 0xb8], eax 
005604f6  lea edx, [ebp - 0x68] 
005604f9  push edx 
005604fa  lea eax, [ebp - 0xc0] 
00560500  push eax 
00560501  lea edx, [ebp - 0xb0] 
00560507  push edx 
00560508  lea eax, [ebp - 0xa0] 
0056050e  push eax 
0056050f  mov dword ptr [ebp - 0x5c], 0 
00560516  mov dword ptr [ebp - 0xc0], 9 
00560520  mov dword ptr [ebp - 0xa8], 0x80020004 
0056052a  mov dword ptr [ebp - 0xb0], 0xa 
00560534  mov dword ptr [ebp - 0x98], 0x12 
0056053e  mov dword ptr [ebp - 0xa0], 2 
00560548  mov ecx, dword ptr [ebx] 
0056054a  push ebx 
0056054b  call dword ptr [ecx + 0x2c] 
0056054e  test eax, eax 
00560550  jge 0x560561 
00560552  push 0x2c 
00560554  push 0x40c928 
00560559  push ebx 
0056055a  push eax 
0056055b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00560561  mov eax, dword ptr [ebp - 0x68] 
00560564  push eax 
00560565  lea ecx, [ebp - 0x48] 
00560568  push ecx 
00560569  mov dword ptr [ebp - 0x68], 0 
00560570  call dword ptr [0x5ea478] __vbaVarSetObj
00560576  lea edx, [ebp - 0x50] 
00560579  push edx 
0056057a  lea eax, [ebp - 0x4c] 
0056057d  push eax 
0056057e  push 2 
00560580  call dword ptr [0x5ea484] __vbaFreeStrList
00560586  add esp, 0xc 
00560589  lea ecx, [ebp - 0x64] 
0056058c  push ecx 
0056058d  lea edx, [ebp - 0x60] 
00560590  push edx 
00560591  push 2 
00560593  call dword ptr [0x5ea300] __vbaFreeObjList
00560599  add esp, 0xc 
0056059c  lea eax, [ebp - 0xc0] 
005605a2  push eax 
005605a3  lea ecx, [ebp - 0xb0] 
005605a9  push ecx 
005605aa  lea edx, [ebp - 0xa0] 
005605b0  push edx 
005605b1  lea eax, [ebp - 0x90] 
005605b7  push eax 
005605b8  lea ecx, [ebp - 0x80] 
005605bb  push ecx 
005605bc  push 5 
005605be  call dword ptr [0x5ea2f0] __vbaFreeVarList
005605c4  mov ebx, dword ptr [0x5ea3fc] 
005605ca  add esp, 0x18 
005605cd  mov ecx, 9 
005605d2  call ebx 
005605d4  mov ecx, 1 
005605d9  mov byte ptr [ebp - 0x160], al 
005605df  call ebx 
005605e1  mov byte ptr [esi + 0x3c], al 
005605e4  mov al, byte ptr [esi + 0x3c] 
005605e7  mov dl, byte ptr [ebp - 0x160] 
005605ed  cmp al, dl 
005605ef  mov eax, dword ptr [0x5e136c] 
005605f4  ja 0x560806 
005605fa  test eax, eax 
005605fc  jne 0x56060e 
005605fe  push 0x5e136c 
00560603  push 0x40c8e8 
00560608  call dword ptr [0x5ea460] __vbaNew2
0056060e  mov eax, dword ptr [0x5e136c] 
00560613  xor ecx, ecx 
00560615  mov cx, word ptr [0x5e0088] 
0056061c  push 0x40c93c 
00560621  mov dword ptr [ebp - 0xfc], eax 
00560627  push ecx 
00560628  call dword ptr [0x5ea2b8] __vbaStrI2
0056062e  mov ebx, dword ptr [0x5ea4e8] 
00560634  mov edx, eax 
00560636  lea ecx, [ebp - 0x4c] 
00560639  call ebx 
0056063b  push eax 
0056063c  call dword ptr [0x5ea318] __vbaStrCat
00560642  mov edx, eax 
00560644  lea ecx, [ebp - 0x50] 
00560647  call ebx 
00560649  push eax 
0056064a  push 0x40e778 
0056064f  call dword ptr [0x5ea318] __vbaStrCat
00560655  mov edx, eax 
00560657  lea ecx, [ebp - 0x54] 
0056065a  call ebx 
0056065c  xor edx, edx 
0056065e  mov dl, byte ptr [esi + 0x3c] 
00560661  push eax 
00560662  push edx 
00560663  call dword ptr [0x5ea410] __vbaStrUI1
00560669  mov edx, eax 
0056066b  lea ecx, [ebp - 0x58] 
0056066e  call ebx 
00560670  push eax 
00560671  call dword ptr [0x5ea318] __vbaStrCat
00560677  lea ecx, [ebp - 0x5c] 
0056067a  mov dword ptr [ebp - 0x78], eax 
0056067d  mov eax, dword ptr [ebp - 0xfc] 
00560683  push ecx 
00560684  lea edx, [ebp - 0x34] 
00560687  mov dword ptr [ebp - 0x80], 8 
0056068e  mov ebx, dword ptr [eax] 
00560690  push edx 
00560691  call dword ptr [0x5ea450] __vbaI2Var
00560697  mov ecx, dword ptr [ebp - 0x80] 
0056069a  mov edx, dword ptr [ebp - 0x7c] 
0056069d  mov dword ptr [ebp - 0x480], ebx 
005606a3  mov ebx, dword ptr [ebp - 0xfc] 
005606a9  push eax 
005606aa  sub esp, 0x10 
005606ad  mov eax, esp 
005606af  mov dword ptr [eax], ecx 
005606b1  mov ecx, dword ptr [ebp - 0x78] 
005606b4  mov dword ptr [eax + 4], edx 
005606b7  mov edx, dword ptr [ebp - 0x74] 
005606ba  mov dword ptr [eax + 8], ecx 
005606bd  mov dword ptr [eax + 0xc], edx 
005606c0  mov eax, dword ptr [ebp - 0x480] 
005606c6  push ebx 
005606c7  call dword ptr [eax + 0x34] 
005606ca  test eax, eax 
005606cc  jge 0x5606dd 
005606ce  push 0x34 
005606d0  push 0x40c8d8 
005606d5  push ebx 
005606d6  push eax 
005606d7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005606dd  mov ecx, dword ptr [esi] 
005606df  push 0x40c928 
005606e4  push 0 
005606e6  push 4 
005606e8  push esi 
005606e9  call dword ptr [ecx + 0x3cc] 
005606ef  push eax 
005606f0  lea edx, [ebp - 0x60] 
005606f3  push edx 
005606f4  call edi 
005606f6  push eax 
005606f7  lea eax, [ebp - 0x90] 
005606fd  push eax 
005606fe  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00560704  add esp, 0x10 
00560707  push eax 
00560708  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056070e  push eax 
0056070f  lea ecx, [ebp - 0x64] 
00560712  push ecx 
00560713  call edi 
00560715  mov ebx, eax 
00560717  mov eax, dword ptr [ebp - 0x5c] 
0056071a  mov dword ptr [ebp - 0xa8], eax 
00560720  lea eax, [esi + 0x3c] 
00560723  mov dword ptr [ebp - 0xc8], eax 
00560729  lea eax, [ebp - 0x68] 
0056072c  push eax 
0056072d  lea ecx, [ebp - 0xb0] 
00560733  push ecx 
00560734  lea eax, [ebp - 0xa0] 
0056073a  push eax 
0056073b  lea ecx, [ebp - 0xd0] 
00560741  push ecx 
00560742  mov dword ptr [ebp - 0x5c], 0 
00560749  mov dword ptr [ebp - 0xb0], 9 
00560753  mov dword ptr [ebp - 0x98], 0x80020004 
0056075d  mov dword ptr [ebp - 0xa0], 0xa 
00560767  mov dword ptr [ebp - 0xd0], 0x4011 
00560771  mov edx, dword ptr [ebx] 
00560773  push ebx 
00560774  call dword ptr [edx + 0x2c] 
00560777  test eax, eax 
00560779  jge 0x56078a 
0056077b  push 0x2c 
0056077d  push 0x40c928 
00560782  push ebx 
00560783  push eax 
00560784  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056078a  mov eax, dword ptr [ebp - 0x68] 
0056078d  push eax 
0056078e  lea edx, [ebp - 0x48] 
00560791  push edx 
00560792  mov dword ptr [ebp - 0x68], 0 
00560799  call dword ptr [0x5ea478] __vbaVarSetObj
0056079f  lea eax, [ebp - 0x58] 
005607a2  push eax 
005607a3  lea ecx, [ebp - 0x54] 
005607a6  push ecx 
005607a7  lea edx, [ebp - 0x50] 
005607aa  push edx 
005607ab  lea eax, [ebp - 0x4c] 
005607ae  push eax 
005607af  push 4 
005607b1  call dword ptr [0x5ea484] __vbaFreeStrList
005607b7  add esp, 0x14 
005607ba  lea ecx, [ebp - 0x64] 
005607bd  push ecx 
005607be  lea edx, [ebp - 0x60] 
005607c1  push edx 
005607c2  push 2 
005607c4  call dword ptr [0x5ea300] __vbaFreeObjList
005607ca  add esp, 0xc 
005607cd  lea eax, [ebp - 0xb0] 
005607d3  push eax 
005607d4  lea ecx, [ebp - 0xa0] 
005607da  push ecx 
005607db  lea edx, [ebp - 0x90] 
005607e1  push edx 
005607e2  lea eax, [ebp - 0x80] 
005607e5  push eax 
005607e6  push 4 
005607e8  call dword ptr [0x5ea2f0] __vbaFreeVarList
005607ee  mov cl, byte ptr [esi + 0x3c] 
005607f1  mov al, 1 
005607f3  add esp, 0x14 
005607f6  add cl, al 
005607f8  jb 0x563e87 
005607fe  mov byte ptr [esi + 0x3c], cl 
00560801  jmp 0x5605e4 
00560806  test eax, eax 
00560808  jne 0x56081a 
0056080a  push 0x5e136c 
0056080f  push 0x40c8e8 
00560814  call dword ptr [0x5ea460] __vbaNew2
0056081a  mov ebx, dword ptr [0x5e136c] 
00560820  xor edx, edx 
00560822  mov dx, word ptr [0x5e0088] 
00560829  push 0x40e3e0 
0056082e  mov dword ptr [ebp - 0xfc], ebx 
00560834  push edx 
00560835  call dword ptr [0x5ea2b8] __vbaStrI2
0056083b  mov edx, eax 
0056083d  lea ecx, [ebp - 0x4c] 
00560840  call dword ptr [0x5ea4e8] __vbaStrMove
00560846  push eax 
00560847  call dword ptr [0x5ea318] __vbaStrCat
0056084d  mov edx, eax 
0056084f  lea ecx, [ebp - 0x50] 
00560852  call dword ptr [0x5ea4e8] __vbaStrMove
00560858  push eax 
00560859  push 0x40e794 
0056085e  call dword ptr [0x5ea318] __vbaStrCat
00560864  mov dword ptr [ebp - 0x78], eax 
00560867  lea eax, [ebp - 0x5c] 
0056086a  push eax 
0056086b  lea ecx, [ebp - 0x34] 
0056086e  mov dword ptr [ebp - 0x80], 8 
00560875  mov ebx, dword ptr [ebx] 
00560877  push ecx 
00560878  call dword ptr [0x5ea450] __vbaI2Var
0056087e  mov ecx, dword ptr [ebp - 0x7c] 
00560881  mov dword ptr [ebp - 0x484], ebx 
00560887  mov ebx, dword ptr [ebp - 0xfc] 
0056088d  push eax 
0056088e  mov eax, dword ptr [ebp - 0x80] 
00560891  sub esp, 0x10 
00560894  mov edx, esp 
00560896  mov dword ptr [edx], eax 
00560898  mov eax, dword ptr [ebp - 0x78] 
0056089b  mov dword ptr [edx + 4], ecx 
0056089e  mov ecx, dword ptr [ebp - 0x74] 
005608a1  mov dword ptr [edx + 8], eax 
005608a4  mov dword ptr [edx + 0xc], ecx 
005608a7  mov edx, dword ptr [ebp - 0x484] 
005608ad  push ebx 
005608ae  call dword ptr [edx + 0x34] 
005608b1  test eax, eax 
005608b3  jge 0x5608c4 
005608b5  push 0x34 
005608b7  push 0x40c8d8 
005608bc  push ebx 
005608bd  push eax 
005608be  call dword ptr [0x5ea324] __vbaHresultCheckObj
005608c4  mov eax, dword ptr [esi] 
005608c6  push 0x40c928 
005608cb  push 0 
005608cd  push 4 
005608cf  push esi 
005608d0  call dword ptr [eax + 0x3cc] 
005608d6  push eax 
005608d7  lea ecx, [ebp - 0x60] 
005608da  push ecx 
005608db  call edi 
005608dd  push eax 
005608de  lea edx, [ebp - 0x90] 
005608e4  push edx 
005608e5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005608eb  add esp, 0x10 
005608ee  push eax 
005608ef  call dword ptr [0x5ea3d4] __vbaCastObjVar
005608f5  push eax 
005608f6  lea eax, [ebp - 0x64] 
005608f9  push eax 
005608fa  call edi 
005608fc  mov ebx, eax 
005608fe  mov eax, dword ptr [ebp - 0x5c] 
00560901  mov dword ptr [ebp - 0xb8], eax 
00560907  mov eax, 0xa 
0056090c  mov dword ptr [ebp - 0xb0], eax 
00560912  mov dword ptr [ebp - 0x98], eax 
00560918  lea edx, [ebp - 0x68] 
0056091b  push edx 
0056091c  lea eax, [ebp - 0xc0] 
00560922  push eax 
00560923  lea edx, [ebp - 0xb0] 
00560929  push edx 
0056092a  lea eax, [ebp - 0xa0] 
00560930  push eax 
00560931  mov dword ptr [ebp - 0x5c], 0 
00560938  mov dword ptr [ebp - 0xc0], 9 
00560942  mov dword ptr [ebp - 0xa8], 0x80020004 
0056094c  mov dword ptr [ebp - 0xa0], 2 
00560956  mov ecx, dword ptr [ebx] 
00560958  push ebx 
00560959  call dword ptr [ecx + 0x2c] 
0056095c  test eax, eax 
0056095e  jge 0x56096f 
00560960  push 0x2c 
00560962  push 0x40c928 
00560967  push ebx 
00560968  push eax 
00560969  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056096f  mov eax, dword ptr [ebp - 0x68] 
00560972  push eax 
00560973  lea ecx, [ebp - 0x48] 
00560976  push ecx 
00560977  mov dword ptr [ebp - 0x68], 0 
0056097e  call dword ptr [0x5ea478] __vbaVarSetObj
00560984  lea edx, [ebp - 0x50] 
00560987  push edx 
00560988  lea eax, [ebp - 0x4c] 
0056098b  push eax 
0056098c  push 2 
0056098e  call dword ptr [0x5ea484] __vbaFreeStrList
00560994  add esp, 0xc 
00560997  lea ecx, [ebp - 0x64] 
0056099a  push ecx 
0056099b  lea edx, [ebp - 0x60] 
0056099e  push edx 
0056099f  push 2 
005609a1  call dword ptr [0x5ea300] __vbaFreeObjList
005609a7  add esp, 0xc 
005609aa  lea eax, [ebp - 0xc0] 
005609b0  push eax 
005609b1  lea ecx, [ebp - 0xb0] 
005609b7  push ecx 
005609b8  lea edx, [ebp - 0xa0] 
005609be  push edx 
005609bf  lea eax, [ebp - 0x90] 
005609c5  push eax 
005609c6  lea ecx, [ebp - 0x80] 
005609c9  push ecx 
005609ca  push 5 
005609cc  call dword ptr [0x5ea2f0] __vbaFreeVarList
005609d2  mov eax, dword ptr [0x5e136c] 
005609d7  add esp, 0x18 
005609da  test eax, eax 
005609dc  jne 0x5609ee 
005609de  push 0x5e136c 
005609e3  push 0x40c8e8 
005609e8  call dword ptr [0x5ea460] __vbaNew2
005609ee  mov ebx, dword ptr [0x5e136c] 
005609f4  xor edx, edx 
005609f6  mov dx, word ptr [0x5e0088] 
005609fd  push 0x40e3e0 
00560a02  mov dword ptr [ebp - 0xfc], ebx 
00560a08  push edx 
00560a09  call dword ptr [0x5ea2b8] __vbaStrI2
00560a0f  mov edx, eax 
00560a11  lea ecx, [ebp - 0x4c] 
00560a14  call dword ptr [0x5ea4e8] __vbaStrMove
00560a1a  push eax 
00560a1b  call dword ptr [0x5ea318] __vbaStrCat
00560a21  mov edx, eax 
00560a23  lea ecx, [ebp - 0x50] 
00560a26  call dword ptr [0x5ea4e8] __vbaStrMove
00560a2c  push eax 
00560a2d  push 0x40e7b4 
00560a32  call dword ptr [0x5ea318] __vbaStrCat
00560a38  mov dword ptr [ebp - 0x78], eax 
00560a3b  lea eax, [ebp - 0x5c] 
00560a3e  push eax 
00560a3f  lea ecx, [ebp - 0x34] 
00560a42  mov dword ptr [ebp - 0x80], 8 
00560a49  mov ebx, dword ptr [ebx] 
00560a4b  push ecx 
00560a4c  call dword ptr [0x5ea450] __vbaI2Var
00560a52  mov ecx, dword ptr [ebp - 0x7c] 
00560a55  mov dword ptr [ebp - 0x488], ebx 
00560a5b  mov ebx, dword ptr [ebp - 0xfc] 
00560a61  push eax 
00560a62  mov eax, dword ptr [ebp - 0x80] 
00560a65  sub esp, 0x10 
00560a68  mov edx, esp 
00560a6a  mov dword ptr [edx], eax 
00560a6c  mov eax, dword ptr [ebp - 0x78] 
00560a6f  mov dword ptr [edx + 4], ecx 
00560a72  mov ecx, dword ptr [ebp - 0x74] 
00560a75  mov dword ptr [edx + 8], eax 
00560a78  mov dword ptr [edx + 0xc], ecx 
00560a7b  mov edx, dword ptr [ebp - 0x488] 
00560a81  push ebx 
00560a82  call dword ptr [edx + 0x34] 
00560a85  test eax, eax 
00560a87  jge 0x560a98 
00560a89  push 0x34 
00560a8b  push 0x40c8d8 
00560a90  push ebx 
00560a91  push eax 
00560a92  call dword ptr [0x5ea324] __vbaHresultCheckObj
00560a98  mov eax, dword ptr [esi] 
00560a9a  push 0x40c928 
00560a9f  push 0 
00560aa1  push 4 
00560aa3  push esi 
00560aa4  call dword ptr [eax + 0x3cc] 
00560aaa  push eax 
00560aab  lea ecx, [ebp - 0x60] 
00560aae  push ecx 
00560aaf  call edi 
00560ab1  push eax 
00560ab2  lea edx, [ebp - 0x90] 
00560ab8  push edx 
00560ab9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00560abf  add esp, 0x10 
00560ac2  push eax 
00560ac3  call dword ptr [0x5ea3d4] __vbaCastObjVar
00560ac9  push eax 
00560aca  lea eax, [ebp - 0x64] 
00560acd  push eax 
00560ace  call edi 
00560ad0  mov ebx, eax 
00560ad2  mov eax, dword ptr [ebp - 0x5c] 
00560ad5  mov dword ptr [ebp - 0xb8], eax 
00560adb  lea edx, [ebp - 0x68] 
00560ade  push edx 
00560adf  lea eax, [ebp - 0xc0] 
00560ae5  push eax 
00560ae6  lea edx, [ebp - 0xb0] 
00560aec  push edx 
00560aed  lea eax, [ebp - 0xa0] 
00560af3  push eax 
00560af4  mov dword ptr [ebp - 0x5c], 0 
00560afb  mov dword ptr [ebp - 0xc0], 9 
00560b05  mov dword ptr [ebp - 0xa8], 0x80020004 
00560b0f  mov dword ptr [ebp - 0xb0], 0xa 
00560b19  mov dword ptr [ebp - 0x98], 0xb 
00560b23  mov dword ptr [ebp - 0xa0], 2 
00560b2d  mov ecx, dword ptr [ebx] 
00560b2f  push ebx 
00560b30  call dword ptr [ecx + 0x2c] 
00560b33  test eax, eax 
00560b35  jge 0x560b46 
00560b37  push 0x2c 
00560b39  push 0x40c928 
00560b3e  push ebx 
00560b3f  push eax 
00560b40  call dword ptr [0x5ea324] __vbaHresultCheckObj
00560b46  mov eax, dword ptr [ebp - 0x68] 
00560b49  push eax 
00560b4a  lea ecx, [ebp - 0x48] 
00560b4d  push ecx 
00560b4e  mov dword ptr [ebp - 0x68], 0 
00560b55  call dword ptr [0x5ea478] __vbaVarSetObj
00560b5b  lea edx, [ebp - 0x50] 
00560b5e  push edx 
00560b5f  lea eax, [ebp - 0x4c] 
00560b62  push eax 
00560b63  push 2 
00560b65  call dword ptr [0x5ea484] __vbaFreeStrList
00560b6b  add esp, 0xc 
00560b6e  lea ecx, [ebp - 0x64] 
00560b71  push ecx 
00560b72  lea edx, [ebp - 0x60] 
00560b75  push edx 
00560b76  push 2 
00560b78  call dword ptr [0x5ea300] __vbaFreeObjList
00560b7e  add esp, 0xc 
00560b81  lea eax, [ebp - 0xc0] 
00560b87  push eax 
00560b88  lea ecx, [ebp - 0xb0] 
00560b8e  push ecx 
00560b8f  lea edx, [ebp - 0xa0] 
00560b95  push edx 
00560b96  lea eax, [ebp - 0x90] 
00560b9c  push eax 
00560b9d  lea ecx, [ebp - 0x80] 
00560ba0  push ecx 
00560ba1  push 5 
00560ba3  call dword ptr [0x5ea2f0] __vbaFreeVarList
00560ba9  mov eax, dword ptr [0x5e136c] 
00560bae  add esp, 0x18 
00560bb1  test eax, eax 
00560bb3  jne 0x560bc5 
00560bb5  push 0x5e136c 
00560bba  push 0x40c8e8 
00560bbf  call dword ptr [0x5ea460] __vbaNew2
00560bc5  mov ebx, dword ptr [0x5e136c] 
00560bcb  xor edx, edx 
00560bcd  mov dx, word ptr [0x5e0088] 
00560bd4  push 0x40e428 
00560bd9  mov dword ptr [ebp - 0xfc], ebx 
00560bdf  push edx 
00560be0  call dword ptr [0x5ea2b8] __vbaStrI2
00560be6  mov edx, eax 
00560be8  lea ecx, [ebp - 0x4c] 
00560beb  call dword ptr [0x5ea4e8] __vbaStrMove
00560bf1  push eax 
00560bf2  call dword ptr [0x5ea318] __vbaStrCat
00560bf8  mov edx, eax 
00560bfa  lea ecx, [ebp - 0x50] 
00560bfd  call dword ptr [0x5ea4e8] __vbaStrMove
00560c03  push eax 
00560c04  push 0x40e7d0 
00560c09  call dword ptr [0x5ea318] __vbaStrCat
00560c0f  mov dword ptr [ebp - 0x78], eax 
00560c12  lea eax, [ebp - 0x5c] 
00560c15  push eax 
00560c16  lea ecx, [ebp - 0x34] 
00560c19  mov dword ptr [ebp - 0x80], 8 
00560c20  mov ebx, dword ptr [ebx] 
00560c22  push ecx 
00560c23  call dword ptr [0x5ea450] __vbaI2Var
00560c29  mov ecx, dword ptr [ebp - 0x7c] 
00560c2c  mov dword ptr [ebp - 0x48c], ebx 
00560c32  mov ebx, dword ptr [ebp - 0xfc] 
00560c38  push eax 
00560c39  mov eax, dword ptr [ebp - 0x80] 
00560c3c  sub esp, 0x10 
00560c3f  mov edx, esp 
00560c41  mov dword ptr [edx], eax 
00560c43  mov eax, dword ptr [ebp - 0x78] 
00560c46  mov dword ptr [edx + 4], ecx 
00560c49  mov ecx, dword ptr [ebp - 0x74] 
00560c4c  mov dword ptr [edx + 8], eax 
00560c4f  mov dword ptr [edx + 0xc], ecx 
00560c52  mov edx, dword ptr [ebp - 0x48c] 
00560c58  push ebx 
00560c59  call dword ptr [edx + 0x34] 
00560c5c  test eax, eax 
00560c5e  jge 0x560c6f 
00560c60  push 0x34 
00560c62  push 0x40c8d8 
00560c67  push ebx 
00560c68  push eax 
00560c69  call dword ptr [0x5ea324] __vbaHresultCheckObj
00560c6f  mov eax, dword ptr [esi] 
00560c71  push 0x40c928 
00560c76  push 0 
00560c78  push 4 
00560c7a  push esi 
00560c7b  call dword ptr [eax + 0x3cc] 
00560c81  push eax 
00560c82  lea ecx, [ebp - 0x60] 
00560c85  push ecx 
00560c86  call edi 
00560c88  push eax 
00560c89  lea edx, [ebp - 0x90] 
00560c8f  push edx 
00560c90  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00560c96  add esp, 0x10 
00560c99  push eax 
00560c9a  call dword ptr [0x5ea3d4] __vbaCastObjVar
00560ca0  push eax 
00560ca1  lea eax, [ebp - 0x64] 
00560ca4  push eax 
00560ca5  call edi 
00560ca7  mov ebx, eax 
00560ca9  mov eax, dword ptr [ebp - 0x5c] 
00560cac  mov dword ptr [ebp - 0xb8], eax 
00560cb2  lea edx, [ebp - 0x68] 
00560cb5  push edx 
00560cb6  lea eax, [ebp - 0xc0] 
00560cbc  push eax 
00560cbd  lea edx, [ebp - 0xb0] 
00560cc3  push edx 
00560cc4  lea eax, [ebp - 0xa0] 
00560cca  push eax 
00560ccb  mov dword ptr [ebp - 0x5c], 0 
00560cd2  mov dword ptr [ebp - 0xc0], 9 
00560cdc  mov dword ptr [ebp - 0xa8], 0x80020004 
00560ce6  mov dword ptr [ebp - 0xb0], 0xa 
00560cf0  mov dword ptr [ebp - 0x98], 0xc 
00560cfa  mov dword ptr [ebp - 0xa0], 2 
00560d04  mov ecx, dword ptr [ebx] 
00560d06  push ebx 
00560d07  call dword ptr [ecx + 0x2c] 
00560d0a  test eax, eax 
00560d0c  jge 0x560d1d 
00560d0e  push 0x2c 
00560d10  push 0x40c928 
00560d15  push ebx 
00560d16  push eax 
00560d17  call dword ptr [0x5ea324] __vbaHresultCheckObj
00560d1d  mov eax, dword ptr [ebp - 0x68] 
00560d20  push eax 
00560d21  lea ecx, [ebp - 0x48] 
00560d24  push ecx 
00560d25  mov dword ptr [ebp - 0x68], 0 
00560d2c  call dword ptr [0x5ea478] __vbaVarSetObj
00560d32  lea edx, [ebp - 0x50] 
00560d35  push edx 
00560d36  lea eax, [ebp - 0x4c] 
00560d39  push eax 
00560d3a  push 2 
00560d3c  call dword ptr [0x5ea484] __vbaFreeStrList
00560d42  add esp, 0xc 
00560d45  lea ecx, [ebp - 0x64] 
00560d48  push ecx 
00560d49  lea edx, [ebp - 0x60] 
00560d4c  push edx 
00560d4d  push 2 
00560d4f  call dword ptr [0x5ea300] __vbaFreeObjList
00560d55  add esp, 0xc 
00560d58  lea eax, [ebp - 0xc0] 
00560d5e  push eax 
00560d5f  lea ecx, [ebp - 0xb0] 
00560d65  push ecx 
00560d66  lea edx, [ebp - 0xa0] 
00560d6c  push edx 
00560d6d  lea eax, [ebp - 0x90] 
00560d73  push eax 
00560d74  lea ecx, [ebp - 0x80] 
00560d77  push ecx 
00560d78  push 5 
00560d7a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00560d80  mov ebx, dword ptr [0x5ea3fc] 
00560d86  add esp, 0x18 
00560d89  mov ecx, 5 
00560d8e  call ebx 
00560d90  mov ecx, 1 
00560d95  mov byte ptr [ebp - 0x168], al 
00560d9b  call ebx 
00560d9d  mov byte ptr [esi + 0x3c], al 
00560da0  mov al, byte ptr [esi + 0x3c] 
00560da3  mov dl, byte ptr [ebp - 0x168] 
00560da9  cmp al, dl 
00560dab  mov eax, dword ptr [0x5e136c] 
00560db0  ja 0x560fc2 
00560db6  test eax, eax 
00560db8  jne 0x560dca 
00560dba  push 0x5e136c 
00560dbf  push 0x40c8e8 
00560dc4  call dword ptr [0x5ea460] __vbaNew2
00560dca  mov eax, dword ptr [0x5e136c] 
00560dcf  xor ecx, ecx 
00560dd1  mov cx, word ptr [0x5e0088] 
00560dd8  push 0x40c93c 
00560ddd  mov dword ptr [ebp - 0xfc], eax 
00560de3  push ecx 
00560de4  call dword ptr [0x5ea2b8] __vbaStrI2
00560dea  mov ebx, dword ptr [0x5ea4e8] 
00560df0  mov edx, eax 
00560df2  lea ecx, [ebp - 0x4c] 
00560df5  call ebx 
00560df7  push eax 
00560df8  call dword ptr [0x5ea318] __vbaStrCat
00560dfe  mov edx, eax 
00560e00  lea ecx, [ebp - 0x50] 
00560e03  call ebx 
00560e05  push eax 
00560e06  push 0x40e7e8 
00560e0b  call dword ptr [0x5ea318] __vbaStrCat
00560e11  mov edx, eax 
00560e13  lea ecx, [ebp - 0x54] 
00560e16  call ebx 
00560e18  xor edx, edx 
00560e1a  mov dl, byte ptr [esi + 0x3c] 
00560e1d  push eax 
00560e1e  push edx 
00560e1f  call dword ptr [0x5ea410] __vbaStrUI1
00560e25  mov edx, eax 
00560e27  lea ecx, [ebp - 0x58] 
00560e2a  call ebx 
00560e2c  push eax 
00560e2d  call dword ptr [0x5ea318] __vbaStrCat
00560e33  lea ecx, [ebp - 0x5c] 
00560e36  mov dword ptr [ebp - 0x78], eax 
00560e39  mov eax, dword ptr [ebp - 0xfc] 
00560e3f  push ecx 
00560e40  lea edx, [ebp - 0x34] 
00560e43  mov dword ptr [ebp - 0x80], 8 
00560e4a  mov ebx, dword ptr [eax] 
00560e4c  push edx 
00560e4d  call dword ptr [0x5ea450] __vbaI2Var
00560e53  mov ecx, dword ptr [ebp - 0x80] 
00560e56  mov edx, dword ptr [ebp - 0x7c] 
00560e59  mov dword ptr [ebp - 0x490], ebx 
00560e5f  mov ebx, dword ptr [ebp - 0xfc] 
00560e65  push eax 
00560e66  sub esp, 0x10 
00560e69  mov eax, esp 
00560e6b  mov dword ptr [eax], ecx 
00560e6d  mov ecx, dword ptr [ebp - 0x78] 
00560e70  mov dword ptr [eax + 4], edx 
00560e73  mov edx, dword ptr [ebp - 0x74] 
00560e76  mov dword ptr [eax + 8], ecx 
00560e79  mov dword ptr [eax + 0xc], edx 
00560e7c  mov eax, dword ptr [ebp - 0x490] 
00560e82  push ebx 
00560e83  call dword ptr [eax + 0x34] 
00560e86  test eax, eax 
00560e88  jge 0x560e99 
00560e8a  push 0x34 
00560e8c  push 0x40c8d8 
00560e91  push ebx 
00560e92  push eax 
00560e93  call dword ptr [0x5ea324] __vbaHresultCheckObj
00560e99  mov ecx, dword ptr [esi] 
00560e9b  push 0x40c928 
00560ea0  push 0 
00560ea2  push 4 
00560ea4  push esi 
00560ea5  call dword ptr [ecx + 0x3d4] 
00560eab  push eax 
00560eac  lea edx, [ebp - 0x60] 
00560eaf  push edx 
00560eb0  call edi 
00560eb2  push eax 
00560eb3  lea eax, [ebp - 0x90] 
00560eb9  push eax 
00560eba  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00560ec0  add esp, 0x10 
00560ec3  push eax 
00560ec4  call dword ptr [0x5ea3d4] __vbaCastObjVar
00560eca  push eax 
00560ecb  lea ecx, [ebp - 0x64] 
00560ece  push ecx 
00560ecf  call edi 
00560ed1  mov ebx, eax 
00560ed3  mov eax, dword ptr [ebp - 0x5c] 
00560ed6  mov dword ptr [ebp - 0xa8], eax 
00560edc  lea eax, [esi + 0x3c] 
00560edf  mov dword ptr [ebp - 0xc8], eax 
00560ee5  lea eax, [ebp - 0x68] 
00560ee8  push eax 
00560ee9  lea ecx, [ebp - 0xb0] 
00560eef  push ecx 
00560ef0  lea eax, [ebp - 0xa0] 
00560ef6  push eax 
00560ef7  lea ecx, [ebp - 0xd0] 
00560efd  push ecx 
00560efe  mov dword ptr [ebp - 0x5c], 0 
00560f05  mov dword ptr [ebp - 0xb0], 9 
00560f0f  mov dword ptr [ebp - 0x98], 0x80020004 
00560f19  mov dword ptr [ebp - 0xa0], 0xa 
00560f23  mov dword ptr [ebp - 0xd0], 0x4011 
00560f2d  mov edx, dword ptr [ebx] 
00560f2f  push ebx 
00560f30  call dword ptr [edx + 0x2c] 
00560f33  test eax, eax 
00560f35  jge 0x560f46 
00560f37  push 0x2c 
00560f39  push 0x40c928 
00560f3e  push ebx 
00560f3f  push eax 
00560f40  call dword ptr [0x5ea324] __vbaHresultCheckObj
00560f46  mov eax, dword ptr [ebp - 0x68] 
00560f49  push eax 
00560f4a  lea edx, [ebp - 0x48] 
00560f4d  push edx 
00560f4e  mov dword ptr [ebp - 0x68], 0 
00560f55  call dword ptr [0x5ea478] __vbaVarSetObj
00560f5b  lea eax, [ebp - 0x58] 
00560f5e  push eax 
00560f5f  lea ecx, [ebp - 0x54] 
00560f62  push ecx 
00560f63  lea edx, [ebp - 0x50] 
00560f66  push edx 
00560f67  lea eax, [ebp - 0x4c] 
00560f6a  push eax 
00560f6b  push 4 
00560f6d  call dword ptr [0x5ea484] __vbaFreeStrList
00560f73  add esp, 0x14 
00560f76  lea ecx, [ebp - 0x64] 
00560f79  push ecx 
00560f7a  lea edx, [ebp - 0x60] 
00560f7d  push edx 
00560f7e  push 2 
00560f80  call dword ptr [0x5ea300] __vbaFreeObjList
00560f86  add esp, 0xc 
00560f89  lea eax, [ebp - 0xb0] 
00560f8f  push eax 
00560f90  lea ecx, [ebp - 0xa0] 
00560f96  push ecx 
00560f97  lea edx, [ebp - 0x90] 
00560f9d  push edx 
00560f9e  lea eax, [ebp - 0x80] 
00560fa1  push eax 
00560fa2  push 4 
00560fa4  call dword ptr [0x5ea2f0] __vbaFreeVarList
00560faa  mov cl, byte ptr [esi + 0x3c] 
00560fad  mov al, 1 
00560faf  add esp, 0x14 
00560fb2  add cl, al 
00560fb4  jb 0x563e87 
00560fba  mov byte ptr [esi + 0x3c], cl 
00560fbd  jmp 0x560da0 
00560fc2  test eax, eax 
00560fc4  jne 0x560fd6 
00560fc6  push 0x5e136c 
00560fcb  push 0x40c8e8 
00560fd0  call dword ptr [0x5ea460] __vbaNew2
00560fd6  mov ebx, dword ptr [0x5e136c] 
00560fdc  xor edx, edx 
00560fde  mov dx, word ptr [0x5e0088] 
00560fe5  push 0x40e3e0 
00560fea  mov dword ptr [ebp - 0xfc], ebx 
00560ff0  push edx 
00560ff1  call dword ptr [0x5ea2b8] __vbaStrI2
00560ff7  mov edx, eax 
00560ff9  lea ecx, [ebp - 0x4c] 
00560ffc  call dword ptr [0x5ea4e8] __vbaStrMove
00561002  push eax 
00561003  call dword ptr [0x5ea318] __vbaStrCat
00561009  mov edx, eax 
0056100b  lea ecx, [ebp - 0x50] 
0056100e  call dword ptr [0x5ea4e8] __vbaStrMove
00561014  push eax 
00561015  push 0x40e7fc 
0056101a  call dword ptr [0x5ea318] __vbaStrCat
00561020  mov dword ptr [ebp - 0x78], eax 
00561023  lea eax, [ebp - 0x5c] 
00561026  push eax 
00561027  lea ecx, [ebp - 0x34] 
0056102a  mov dword ptr [ebp - 0x80], 8 
00561031  mov ebx, dword ptr [ebx] 
00561033  push ecx 
00561034  call dword ptr [0x5ea450] __vbaI2Var
0056103a  mov ecx, dword ptr [ebp - 0x7c] 
0056103d  mov dword ptr [ebp - 0x494], ebx 
00561043  mov ebx, dword ptr [ebp - 0xfc] 
00561049  push eax 
0056104a  mov eax, dword ptr [ebp - 0x80] 
0056104d  sub esp, 0x10 
00561050  mov edx, esp 
00561052  mov dword ptr [edx], eax 
00561054  mov eax, dword ptr [ebp - 0x78] 
00561057  mov dword ptr [edx + 4], ecx 
0056105a  mov ecx, dword ptr [ebp - 0x74] 
0056105d  mov dword ptr [edx + 8], eax 
00561060  mov dword ptr [edx + 0xc], ecx 
00561063  mov edx, dword ptr [ebp - 0x494] 
00561069  push ebx 
0056106a  call dword ptr [edx + 0x34] 
0056106d  test eax, eax 
0056106f  jge 0x561080 
00561071  push 0x34 
00561073  push 0x40c8d8 
00561078  push ebx 
00561079  push eax 
0056107a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00561080  mov eax, dword ptr [esi] 
00561082  push 0x40c928 
00561087  push 0 
00561089  push 4 
0056108b  push esi 
0056108c  call dword ptr [eax + 0x3d4] 
00561092  push eax 
00561093  lea ecx, [ebp - 0x60] 
00561096  push ecx 
00561097  call edi 
00561099  push eax 
0056109a  lea edx, [ebp - 0x90] 
005610a0  push edx 
005610a1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005610a7  add esp, 0x10 
005610aa  push eax 
005610ab  call dword ptr [0x5ea3d4] __vbaCastObjVar
005610b1  push eax 
005610b2  lea eax, [ebp - 0x64] 
005610b5  push eax 
005610b6  call edi 
005610b8  mov ebx, eax 
005610ba  mov eax, dword ptr [ebp - 0x5c] 
005610bd  mov dword ptr [ebp - 0xb8], eax 
005610c3  lea edx, [ebp - 0x68] 
005610c6  push edx 
005610c7  lea eax, [ebp - 0xc0] 
005610cd  push eax 
005610ce  lea edx, [ebp - 0xb0] 
005610d4  push edx 
005610d5  lea eax, [ebp - 0xa0] 
005610db  push eax 
005610dc  mov dword ptr [ebp - 0x5c], 0 
005610e3  mov dword ptr [ebp - 0xc0], 9 
005610ed  mov dword ptr [ebp - 0xa8], 0x80020004 
005610f7  mov dword ptr [ebp - 0xb0], 0xa 
00561101  mov dword ptr [ebp - 0x98], 6 
0056110b  mov dword ptr [ebp - 0xa0], 2 
00561115  mov ecx, dword ptr [ebx] 
00561117  push ebx 
00561118  call dword ptr [ecx + 0x2c] 
0056111b  test eax, eax 
0056111d  jge 0x56112e 
0056111f  push 0x2c 
00561121  push 0x40c928 
00561126  push ebx 
00561127  push eax 
00561128  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056112e  mov eax, dword ptr [ebp - 0x68] 
00561131  push eax 
00561132  lea ecx, [ebp - 0x48] 
00561135  push ecx 
00561136  mov dword ptr [ebp - 0x68], 0 
0056113d  call dword ptr [0x5ea478] __vbaVarSetObj
00561143  lea edx, [ebp - 0x50] 
00561146  push edx 
00561147  lea eax, [ebp - 0x4c] 
0056114a  push eax 
0056114b  push 2 
0056114d  call dword ptr [0x5ea484] __vbaFreeStrList
00561153  add esp, 0xc 
00561156  lea ecx, [ebp - 0x64] 
00561159  push ecx 
0056115a  lea edx, [ebp - 0x60] 
0056115d  push edx 
0056115e  push 2 
00561160  call dword ptr [0x5ea300] __vbaFreeObjList
00561166  add esp, 0xc 
00561169  lea eax, [ebp - 0xc0] 
0056116f  push eax 
00561170  lea ecx, [ebp - 0xb0] 
00561176  push ecx 
00561177  lea edx, [ebp - 0xa0] 
0056117d  push edx 
0056117e  lea eax, [ebp - 0x90] 
00561184  push eax 
00561185  lea ecx, [ebp - 0x80] 
00561188  push ecx 
00561189  push 5 
0056118b  call dword ptr [0x5ea2f0] __vbaFreeVarList
00561191  mov eax, dword ptr [0x5e136c] 
00561196  add esp, 0x18 
00561199  test eax, eax 
0056119b  jne 0x5611ad 
0056119d  push 0x5e136c 
005611a2  push 0x40c8e8 
005611a7  call dword ptr [0x5ea460] __vbaNew2
005611ad  mov ebx, dword ptr [0x5e136c] 
005611b3  xor edx, edx 
005611b5  mov dx, word ptr [0x5e0088] 
005611bc  push 0x40e3e0 
005611c1  mov dword ptr [ebp - 0xfc], ebx 
005611c7  push edx 
005611c8  call dword ptr [0x5ea2b8] __vbaStrI2
005611ce  mov edx, eax 
005611d0  lea ecx, [ebp - 0x4c] 
005611d3  call dword ptr [0x5ea4e8] __vbaStrMove
005611d9  push eax 
005611da  call dword ptr [0x5ea318] __vbaStrCat
005611e0  mov edx, eax 
005611e2  lea ecx, [ebp - 0x50] 
005611e5  call dword ptr [0x5ea4e8] __vbaStrMove
005611eb  push eax 
005611ec  push 0x40e818 
005611f1  call dword ptr [0x5ea318] __vbaStrCat
005611f7  mov dword ptr [ebp - 0x78], eax 
005611fa  lea eax, [ebp - 0x5c] 
005611fd  push eax 
005611fe  lea ecx, [ebp - 0x34] 
00561201  mov dword ptr [ebp - 0x80], 8 
00561208  mov ebx, dword ptr [ebx] 
0056120a  push ecx 
0056120b  call dword ptr [0x5ea450] __vbaI2Var
00561211  mov ecx, dword ptr [ebp - 0x7c] 
00561214  mov dword ptr [ebp - 0x498], ebx 
0056121a  mov ebx, dword ptr [ebp - 0xfc] 
00561220  push eax 
00561221  mov eax, dword ptr [ebp - 0x80] 
00561224  sub esp, 0x10 
00561227  mov edx, esp 
00561229  mov dword ptr [edx], eax 
0056122b  mov eax, dword ptr [ebp - 0x78] 
0056122e  mov dword ptr [edx + 4], ecx 
00561231  mov ecx, dword ptr [ebp - 0x74] 
00561234  mov dword ptr [edx + 8], eax 
00561237  mov dword ptr [edx + 0xc], ecx 
0056123a  mov edx, dword ptr [ebp - 0x498] 
00561240  push ebx 
00561241  call dword ptr [edx + 0x34] 
00561244  test eax, eax 
00561246  jge 0x561257 
00561248  push 0x34 
0056124a  push 0x40c8d8 
0056124f  push ebx 
00561250  push eax 
00561251  call dword ptr [0x5ea324] __vbaHresultCheckObj
00561257  mov eax, dword ptr [esi] 
00561259  push 0x40c928 
0056125e  push 0 
00561260  push 4 
00561262  push esi 
00561263  call dword ptr [eax + 0x3d4] 
00561269  push eax 
0056126a  lea ecx, [ebp - 0x60] 
0056126d  push ecx 
0056126e  call edi 
00561270  push eax 
00561271  lea edx, [ebp - 0x90] 
00561277  push edx 
00561278  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056127e  add esp, 0x10 
00561281  push eax 
00561282  call dword ptr [0x5ea3d4] __vbaCastObjVar
00561288  push eax 
00561289  lea eax, [ebp - 0x64] 
0056128c  push eax 
0056128d  call edi 
0056128f  mov ebx, eax 
00561291  mov eax, dword ptr [ebp - 0x5c] 
00561294  mov dword ptr [ebp - 0xb8], eax 
0056129a  lea edx, [ebp - 0x68] 
0056129d  push edx 
0056129e  lea eax, [ebp - 0xc0] 
005612a4  push eax 
005612a5  lea edx, [ebp - 0xb0] 
005612ab  push edx 
005612ac  lea eax, [ebp - 0xa0] 
005612b2  push eax 
005612b3  mov dword ptr [ebp - 0x5c], 0 
005612ba  mov dword ptr [ebp - 0xc0], 9 
005612c4  mov dword ptr [ebp - 0xa8], 0x80020004 
005612ce  mov dword ptr [ebp - 0xb0], 0xa 
005612d8  mov dword ptr [ebp - 0x98], 7 
005612e2  mov dword ptr [ebp - 0xa0], 2 
005612ec  mov ecx, dword ptr [ebx] 
005612ee  push ebx 
005612ef  call dword ptr [ecx + 0x2c] 
005612f2  test eax, eax 
005612f4  jge 0x561305 
005612f6  push 0x2c 
005612f8  push 0x40c928 
005612fd  push ebx 
005612fe  push eax 
005612ff  call dword ptr [0x5ea324] __vbaHresultCheckObj
00561305  mov eax, dword ptr [ebp - 0x68] 
00561308  push eax 
00561309  lea ecx, [ebp - 0x48] 
0056130c  push ecx 
0056130d  mov dword ptr [ebp - 0x68], 0 
00561314  call dword ptr [0x5ea478] __vbaVarSetObj
0056131a  lea edx, [ebp - 0x50] 
0056131d  push edx 
0056131e  lea eax, [ebp - 0x4c] 
00561321  push eax 
00561322  push 2 
00561324  call dword ptr [0x5ea484] __vbaFreeStrList
0056132a  add esp, 0xc 
0056132d  lea ecx, [ebp - 0x64] 
00561330  push ecx 
00561331  lea edx, [ebp - 0x60] 
00561334  push edx 
00561335  push 2 
00561337  call dword ptr [0x5ea300] __vbaFreeObjList
0056133d  add esp, 0xc 
00561340  lea eax, [ebp - 0xc0] 
00561346  push eax 
00561347  lea ecx, [ebp - 0xb0] 
0056134d  push ecx 
0056134e  lea edx, [ebp - 0xa0] 
00561354  push edx 
00561355  lea eax, [ebp - 0x90] 
0056135b  push eax 
0056135c  lea ecx, [ebp - 0x80] 
0056135f  push ecx 
00561360  push 5 
00561362  call dword ptr [0x5ea2f0] __vbaFreeVarList
00561368  mov eax, dword ptr [0x5e136c] 
0056136d  add esp, 0x18 
00561370  test eax, eax 
00561372  jne 0x561384 
00561374  push 0x5e136c 
00561379  push 0x40c8e8 
0056137e  call dword ptr [0x5ea460] __vbaNew2
00561384  mov ebx, dword ptr [0x5e136c] 
0056138a  xor edx, edx 
0056138c  mov dx, word ptr [0x5e0088] 
00561393  push 0x40c93c 
00561398  mov dword ptr [ebp - 0xfc], ebx 
0056139e  push edx 
0056139f  call dword ptr [0x5ea2b8] __vbaStrI2
005613a5  mov edx, eax 
005613a7  lea ecx, [ebp - 0x4c] 
005613aa  call dword ptr [0x5ea4e8] __vbaStrMove
005613b0  push eax 
005613b1  call dword ptr [0x5ea318] __vbaStrCat
005613b7  mov edx, eax 
005613b9  lea ecx, [ebp - 0x50] 
005613bc  call dword ptr [0x5ea4e8] __vbaStrMove
005613c2  push eax 
005613c3  push 0x40e830 
005613c8  call dword ptr [0x5ea318] __vbaStrCat
005613ce  mov dword ptr [ebp - 0x78], eax 
005613d1  lea eax, [ebp - 0x5c] 
005613d4  push eax 
005613d5  lea ecx, [ebp - 0x34] 
005613d8  mov dword ptr [ebp - 0x80], 8 
005613df  mov ebx, dword ptr [ebx] 
005613e1  push ecx 
005613e2  call dword ptr [0x5ea450] __vbaI2Var
005613e8  mov ecx, dword ptr [ebp - 0x7c] 
005613eb  mov dword ptr [ebp - 0x49c], ebx 
005613f1  mov ebx, dword ptr [ebp - 0xfc] 
005613f7  push eax 
005613f8  mov eax, dword ptr [ebp - 0x80] 
005613fb  sub esp, 0x10 
005613fe  mov edx, esp 
00561400  mov dword ptr [edx], eax 
00561402  mov eax, dword ptr [ebp - 0x78] 
00561405  mov dword ptr [edx + 4], ecx 
00561408  mov ecx, dword ptr [ebp - 0x74] 
0056140b  mov dword ptr [edx + 8], eax 
0056140e  mov dword ptr [edx + 0xc], ecx 
00561411  mov edx, dword ptr [ebp - 0x49c] 
00561417  push ebx 
00561418  call dword ptr [edx + 0x34] 
0056141b  test eax, eax 
0056141d  jge 0x56142e 
0056141f  push 0x34 
00561421  push 0x40c8d8 
00561426  push ebx 
00561427  push eax 
00561428  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056142e  mov eax, dword ptr [esi] 
00561430  push 0x40c928 
00561435  push 0 
00561437  push 4 
00561439  push esi 
0056143a  call dword ptr [eax + 0x3d0] 
00561440  push eax 
00561441  lea ecx, [ebp - 0x60] 
00561444  push ecx 
00561445  call edi 
00561447  push eax 
00561448  lea edx, [ebp - 0x90] 
0056144e  push edx 
0056144f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00561455  add esp, 0x10 
00561458  push eax 
00561459  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056145f  push eax 
00561460  lea eax, [ebp - 0x64] 
00561463  push eax 
00561464  call edi 
00561466  mov ebx, eax 
00561468  mov eax, dword ptr [ebp - 0x5c] 
0056146b  mov dword ptr [ebp - 0xb8], eax 
00561471  lea edx, [ebp - 0x68] 
00561474  push edx 
00561475  lea eax, [ebp - 0xc0] 
0056147b  push eax 
0056147c  lea edx, [ebp - 0xb0] 
00561482  push edx 
00561483  lea eax, [ebp - 0xa0] 
00561489  push eax 
0056148a  mov dword ptr [ebp - 0x5c], 0 
00561491  mov dword ptr [ebp - 0xc0], 9 
0056149b  mov dword ptr [ebp - 0xa8], 0x80020004 
005614a5  mov dword ptr [ebp - 0xb0], 0xa 
005614af  mov dword ptr [ebp - 0x98], 1 
005614b9  mov dword ptr [ebp - 0xa0], 2 
005614c3  mov ecx, dword ptr [ebx] 
005614c5  push ebx 
005614c6  call dword ptr [ecx + 0x2c] 
005614c9  test eax, eax 
005614cb  jge 0x5614dc 
005614cd  push 0x2c 
005614cf  push 0x40c928 
005614d4  push ebx 
005614d5  push eax 
005614d6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005614dc  mov eax, dword ptr [ebp - 0x68] 
005614df  push eax 
005614e0  lea ecx, [ebp - 0x48] 
005614e3  push ecx 
005614e4  mov dword ptr [ebp - 0x68], 0 
005614eb  call dword ptr [0x5ea478] __vbaVarSetObj
005614f1  lea edx, [ebp - 0x50] 
005614f4  push edx 
005614f5  lea eax, [ebp - 0x4c] 
005614f8  push eax 
005614f9  push 2 
005614fb  call dword ptr [0x5ea484] __vbaFreeStrList
00561501  add esp, 0xc 
00561504  lea ecx, [ebp - 0x64] 
00561507  push ecx 
00561508  lea edx, [ebp - 0x60] 
0056150b  push edx 
0056150c  push 2 
0056150e  call dword ptr [0x5ea300] __vbaFreeObjList
00561514  add esp, 0xc 
00561517  lea eax, [ebp - 0xc0] 
0056151d  push eax 
0056151e  lea ecx, [ebp - 0xb0] 
00561524  push ecx 
00561525  lea edx, [ebp - 0xa0] 
0056152b  push edx 
0056152c  lea eax, [ebp - 0x90] 
00561532  push eax 
00561533  lea ecx, [ebp - 0x80] 
00561536  push ecx 
00561537  push 5 
00561539  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056153f  mov eax, dword ptr [0x5e136c] 
00561544  add esp, 0x18 
00561547  test eax, eax 
00561549  jne 0x56155b 
0056154b  push 0x5e136c 
00561550  push 0x40c8e8 
00561555  call dword ptr [0x5ea460] __vbaNew2
0056155b  mov ebx, dword ptr [0x5e136c] 
00561561  xor edx, edx 
00561563  mov dx, word ptr [0x5e0088] 
0056156a  push 0x40c93c 
0056156f  mov dword ptr [ebp - 0xfc], ebx 
00561575  push edx 
00561576  call dword ptr [0x5ea2b8] __vbaStrI2
0056157c  mov edx, eax 
0056157e  lea ecx, [ebp - 0x4c] 
00561581  call dword ptr [0x5ea4e8] __vbaStrMove
00561587  push eax 
00561588  call dword ptr [0x5ea318] __vbaStrCat
0056158e  mov edx, eax 
00561590  lea ecx, [ebp - 0x50] 
00561593  call dword ptr [0x5ea4e8] __vbaStrMove
00561599  push eax 
0056159a  push 0x40e848 
0056159f  call dword ptr [0x5ea318] __vbaStrCat
005615a5  mov dword ptr [ebp - 0x78], eax 
005615a8  lea eax, [ebp - 0x5c] 
005615ab  push eax 
005615ac  lea ecx, [ebp - 0x34] 
005615af  mov dword ptr [ebp - 0x80], 8 
005615b6  mov ebx, dword ptr [ebx] 
005615b8  push ecx 
005615b9  call dword ptr [0x5ea450] __vbaI2Var
005615bf  mov ecx, dword ptr [ebp - 0x7c] 
005615c2  mov dword ptr [ebp - 0x4a0], ebx 
005615c8  mov ebx, dword ptr [ebp - 0xfc] 
005615ce  push eax 
005615cf  mov eax, dword ptr [ebp - 0x80] 
005615d2  sub esp, 0x10 
005615d5  mov edx, esp 
005615d7  mov dword ptr [edx], eax 
005615d9  mov eax, dword ptr [ebp - 0x78] 
005615dc  mov dword ptr [edx + 4], ecx 
005615df  mov ecx, dword ptr [ebp - 0x74] 
005615e2  mov dword ptr [edx + 8], eax 
005615e5  mov dword ptr [edx + 0xc], ecx 
005615e8  mov edx, dword ptr [ebp - 0x4a0] 
005615ee  push ebx 
005615ef  call dword ptr [edx + 0x34] 
005615f2  test eax, eax 
005615f4  jge 0x561605 
005615f6  push 0x34 
005615f8  push 0x40c8d8 
005615fd  push ebx 
005615fe  push eax 
005615ff  call dword ptr [0x5ea324] __vbaHresultCheckObj
00561605  mov eax, dword ptr [esi] 
00561607  push 0x40c928 
0056160c  push 0 
0056160e  push 4 
00561610  push esi 
00561611  call dword ptr [eax + 0x3d0] 
00561617  push eax 
00561618  lea ecx, [ebp - 0x60] 
0056161b  push ecx 
0056161c  call edi 
0056161e  push eax 
0056161f  lea edx, [ebp - 0x90] 
00561625  push edx 
00561626  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056162c  add esp, 0x10 
0056162f  push eax 
00561630  call dword ptr [0x5ea3d4] __vbaCastObjVar
00561636  push eax 
00561637  lea eax, [ebp - 0x64] 
0056163a  push eax 
0056163b  call edi 
0056163d  mov ebx, eax 
0056163f  mov eax, dword ptr [ebp - 0x5c] 
00561642  mov dword ptr [ebp - 0xb8], eax 
00561648  mov eax, 2 
0056164d  mov dword ptr [ebp - 0x98], eax 
00561653  mov dword ptr [ebp - 0xa0], eax 
00561659  lea edx, [ebp - 0x68] 
0056165c  push edx 
0056165d  lea eax, [ebp - 0xc0] 
00561663  push eax 
00561664  lea edx, [ebp - 0xb0] 
0056166a  push edx 
0056166b  lea eax, [ebp - 0xa0] 
00561671  push eax 
00561672  mov dword ptr [ebp - 0x5c], 0 
00561679  mov dword ptr [ebp - 0xc0], 9 
00561683  mov dword ptr [ebp - 0xa8], 0x80020004 
0056168d  mov dword ptr [ebp - 0xb0], 0xa 
00561697  mov ecx, dword ptr [ebx] 
00561699  push ebx 
0056169a  call dword ptr [ecx + 0x2c] 
0056169d  test eax, eax 
0056169f  jge 0x5616b0 
005616a1  push 0x2c 
005616a3  push 0x40c928 
005616a8  push ebx 
005616a9  push eax 
005616aa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005616b0  mov eax, dword ptr [ebp - 0x68] 
005616b3  push eax 
005616b4  lea ecx, [ebp - 0x48] 
005616b7  push ecx 
005616b8  mov dword ptr [ebp - 0x68], 0 
005616bf  call dword ptr [0x5ea478] __vbaVarSetObj
005616c5  lea edx, [ebp - 0x50] 
005616c8  push edx 
005616c9  lea eax, [ebp - 0x4c] 
005616cc  push eax 
005616cd  push 2 
005616cf  call dword ptr [0x5ea484] __vbaFreeStrList
005616d5  add esp, 0xc 
005616d8  lea ecx, [ebp - 0x64] 
005616db  push ecx 
005616dc  lea edx, [ebp - 0x60] 
005616df  push edx 
005616e0  push 2 
005616e2  call dword ptr [0x5ea300] __vbaFreeObjList
005616e8  add esp, 0xc 
005616eb  lea eax, [ebp - 0xc0] 
005616f1  push eax 
005616f2  lea ecx, [ebp - 0xb0] 
005616f8  push ecx 
005616f9  lea edx, [ebp - 0xa0] 
005616ff  push edx 
00561700  lea eax, [ebp - 0x90] 
00561706  push eax 
00561707  lea ecx, [ebp - 0x80] 
0056170a  push ecx 
0056170b  push 5 
0056170d  call dword ptr [0x5ea2f0] __vbaFreeVarList
00561713  mov eax, dword ptr [0x5e136c] 
00561718  add esp, 0x18 
0056171b  test eax, eax 
0056171d  jne 0x56172f 
0056171f  push 0x5e136c 
00561724  push 0x40c8e8 
00561729  call dword ptr [0x5ea460] __vbaNew2
0056172f  mov ebx, dword ptr [0x5e136c] 
00561735  xor edx, edx 
00561737  mov dx, word ptr [0x5e0088] 
0056173e  push 0x40c93c 
00561743  mov dword ptr [ebp - 0xfc], ebx 
00561749  push edx 
0056174a  call dword ptr [0x5ea2b8] __vbaStrI2
00561750  mov edx, eax 
00561752  lea ecx, [ebp - 0x4c] 
00561755  call dword ptr [0x5ea4e8] __vbaStrMove
0056175b  push eax 
0056175c  call dword ptr [0x5ea318] __vbaStrCat
00561762  mov edx, eax 
00561764  lea ecx, [ebp - 0x50] 
00561767  call dword ptr [0x5ea4e8] __vbaStrMove
0056176d  push eax 
0056176e  push 0x40e864 
00561773  call dword ptr [0x5ea318] __vbaStrCat
00561779  mov dword ptr [ebp - 0x78], eax 
0056177c  lea eax, [ebp - 0x5c] 
0056177f  push eax 
00561780  lea ecx, [ebp - 0x34] 
00561783  mov dword ptr [ebp - 0x80], 8 
0056178a  mov ebx, dword ptr [ebx] 
0056178c  push ecx 
0056178d  call dword ptr [0x5ea450] __vbaI2Var
00561793  mov ecx, dword ptr [ebp - 0x7c] 
00561796  mov dword ptr [ebp - 0x4a4], ebx 
0056179c  mov ebx, dword ptr [ebp - 0xfc] 
005617a2  push eax 
005617a3  mov eax, dword ptr [ebp - 0x80] 
005617a6  sub esp, 0x10 
005617a9  mov edx, esp 
005617ab  mov dword ptr [edx], eax 
005617ad  mov eax, dword ptr [ebp - 0x78] 
005617b0  mov dword ptr [edx + 4], ecx 
005617b3  mov ecx, dword ptr [ebp - 0x74] 
005617b6  mov dword ptr [edx + 8], eax 
005617b9  mov dword ptr [edx + 0xc], ecx 
005617bc  mov edx, dword ptr [ebp - 0x4a4] 
005617c2  push ebx 
005617c3  call dword ptr [edx + 0x34] 
005617c6  test eax, eax 
005617c8  jge 0x5617d9 
005617ca  push 0x34 
005617cc  push 0x40c8d8 
005617d1  push ebx 
005617d2  push eax 
005617d3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005617d9  mov eax, dword ptr [esi] 
005617db  push 0x40c928 
005617e0  push 0 
005617e2  push 4 
005617e4  push esi 
005617e5  call dword ptr [eax + 0x3d0] 
005617eb  push eax 
005617ec  lea ecx, [ebp - 0x60] 
005617ef  push ecx 
005617f0  call edi 
005617f2  push eax 
005617f3  lea edx, [ebp - 0x90] 
005617f9  push edx 
005617fa  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00561800  add esp, 0x10 
00561803  push eax 
00561804  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056180a  push eax 
0056180b  lea eax, [ebp - 0x64] 
0056180e  push eax 
0056180f  call edi 
00561811  mov ebx, eax 
00561813  mov eax, dword ptr [ebp - 0x5c] 
00561816  mov dword ptr [ebp - 0xb8], eax 
0056181c  lea edx, [ebp - 0x68] 
0056181f  push edx 
00561820  lea eax, [ebp - 0xc0] 
00561826  push eax 
00561827  lea edx, [ebp - 0xb0] 
0056182d  push edx 
0056182e  lea eax, [ebp - 0xa0] 
00561834  push eax 
00561835  mov dword ptr [ebp - 0x5c], 0 
0056183c  mov dword ptr [ebp - 0xc0], 9 
00561846  mov dword ptr [ebp - 0xa8], 0x80020004 
00561850  mov dword ptr [ebp - 0xb0], 0xa 
0056185a  mov dword ptr [ebp - 0x98], 3 
00561864  mov dword ptr [ebp - 0xa0], 2 
0056186e  mov ecx, dword ptr [ebx] 
00561870  push ebx 
00561871  call dword ptr [ecx + 0x2c] 
00561874  test eax, eax 
00561876  jge 0x561887 
00561878  push 0x2c 
0056187a  push 0x40c928 
0056187f  push ebx 
00561880  push eax 
00561881  call dword ptr [0x5ea324] __vbaHresultCheckObj
00561887  mov eax, dword ptr [ebp - 0x68] 
0056188a  push eax 
0056188b  lea ecx, [ebp - 0x48] 
0056188e  push ecx 
0056188f  mov dword ptr [ebp - 0x68], 0 
00561896  call dword ptr [0x5ea478] __vbaVarSetObj
0056189c  lea edx, [ebp - 0x50] 
0056189f  push edx 
005618a0  lea eax, [ebp - 0x4c] 
005618a3  push eax 
005618a4  push 2 
005618a6  call dword ptr [0x5ea484] __vbaFreeStrList
005618ac  add esp, 0xc 
005618af  lea ecx, [ebp - 0x64] 
005618b2  push ecx 
005618b3  lea edx, [ebp - 0x60] 
005618b6  push edx 
005618b7  push 2 
005618b9  call dword ptr [0x5ea300] __vbaFreeObjList
005618bf  add esp, 0xc 
005618c2  lea eax, [ebp - 0xc0] 
005618c8  push eax 
005618c9  lea ecx, [ebp - 0xb0] 
005618cf  push ecx 
005618d0  lea edx, [ebp - 0xa0] 
005618d6  push edx 
005618d7  lea eax, [ebp - 0x90] 
005618dd  push eax 
005618de  lea ecx, [ebp - 0x80] 
005618e1  push ecx 
005618e2  push 5 
005618e4  call dword ptr [0x5ea2f0] __vbaFreeVarList
005618ea  mov eax, dword ptr [0x5e136c] 
005618ef  add esp, 0x18 
005618f2  test eax, eax 
005618f4  jne 0x561906 
005618f6  push 0x5e136c 
005618fb  push 0x40c8e8 
00561900  call dword ptr [0x5ea460] __vbaNew2
00561906  mov ebx, dword ptr [0x5e136c] 
0056190c  xor edx, edx 
0056190e  mov dx, word ptr [0x5e0088] 
00561915  push 0x40e3e0 
0056191a  mov dword ptr [ebp - 0xfc], ebx 
00561920  push edx 
00561921  call dword ptr [0x5ea2b8] __vbaStrI2
00561927  mov edx, eax 
00561929  lea ecx, [ebp - 0x4c] 
0056192c  call dword ptr [0x5ea4e8] __vbaStrMove
00561932  push eax 
00561933  call dword ptr [0x5ea318] __vbaStrCat
00561939  mov edx, eax 
0056193b  lea ecx, [ebp - 0x50] 
0056193e  call dword ptr [0x5ea4e8] __vbaStrMove
00561944  push eax 
00561945  push 0x40e830 
0056194a  call dword ptr [0x5ea318] __vbaStrCat
00561950  mov dword ptr [ebp - 0x78], eax 
00561953  lea eax, [ebp - 0x5c] 
00561956  push eax 
00561957  lea ecx, [ebp - 0x34] 
0056195a  mov dword ptr [ebp - 0x80], 8 
00561961  mov ebx, dword ptr [ebx] 
00561963  push ecx 
00561964  call dword ptr [0x5ea450] __vbaI2Var
0056196a  mov ecx, dword ptr [ebp - 0x7c] 
0056196d  mov dword ptr [ebp - 0x4a8], ebx 
00561973  mov ebx, dword ptr [ebp - 0xfc] 
00561979  push eax 
0056197a  mov eax, dword ptr [ebp - 0x80] 
0056197d  sub esp, 0x10 
00561980  mov edx, esp 
00561982  mov dword ptr [edx], eax 
00561984  mov eax, dword ptr [ebp - 0x78] 
00561987  mov dword ptr [edx + 4], ecx 
0056198a  mov ecx, dword ptr [ebp - 0x74] 
0056198d  mov dword ptr [edx + 8], eax 
00561990  mov dword ptr [edx + 0xc], ecx 
00561993  mov edx, dword ptr [ebp - 0x4a8] 
00561999  push ebx 
0056199a  call dword ptr [edx + 0x34] 
0056199d  test eax, eax 
0056199f  jge 0x5619b0 
005619a1  push 0x34 
005619a3  push 0x40c8d8 
005619a8  push ebx 
005619a9  push eax 
005619aa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005619b0  mov eax, dword ptr [esi] 
005619b2  push 0x40c928 
005619b7  push 0 
005619b9  push 4 
005619bb  push esi 
005619bc  call dword ptr [eax + 0x3d0] 
005619c2  push eax 
005619c3  lea ecx, [ebp - 0x60] 
005619c6  push ecx 
005619c7  call edi 
005619c9  push eax 
005619ca  lea edx, [ebp - 0x90] 
005619d0  push edx 
005619d1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005619d7  add esp, 0x10 
005619da  push eax 
005619db  call dword ptr [0x5ea3d4] __vbaCastObjVar
005619e1  push eax 
005619e2  lea eax, [ebp - 0x64] 
005619e5  push eax 
005619e6  call edi 
005619e8  mov ebx, eax 
005619ea  mov eax, dword ptr [ebp - 0x5c] 
005619ed  mov dword ptr [ebp - 0xb8], eax 
005619f3  lea edx, [ebp - 0x68] 
005619f6  push edx 
005619f7  lea eax, [ebp - 0xc0] 
005619fd  push eax 
005619fe  lea edx, [ebp - 0xb0] 
00561a04  push edx 
00561a05  lea eax, [ebp - 0xa0] 
00561a0b  push eax 
00561a0c  mov dword ptr [ebp - 0x5c], 0 
00561a13  mov dword ptr [ebp - 0xc0], 9 
00561a1d  mov dword ptr [ebp - 0xa8], 0x80020004 
00561a27  mov dword ptr [ebp - 0xb0], 0xa 
00561a31  mov dword ptr [ebp - 0x98], 4 
00561a3b  mov dword ptr [ebp - 0xa0], 2 
00561a45  mov ecx, dword ptr [ebx] 
00561a47  push ebx 
00561a48  call dword ptr [ecx + 0x2c] 
00561a4b  test eax, eax 
00561a4d  jge 0x561a5e 
00561a4f  push 0x2c 
00561a51  push 0x40c928 
00561a56  push ebx 
00561a57  push eax 
00561a58  call dword ptr [0x5ea324] __vbaHresultCheckObj
00561a5e  mov eax, dword ptr [ebp - 0x68] 
00561a61  push eax 
00561a62  lea ecx, [ebp - 0x48] 
00561a65  push ecx 
00561a66  mov dword ptr [ebp - 0x68], 0 
00561a6d  call dword ptr [0x5ea478] __vbaVarSetObj
00561a73  lea edx, [ebp - 0x50] 
00561a76  push edx 
00561a77  lea eax, [ebp - 0x4c] 
00561a7a  push eax 
00561a7b  push 2 
00561a7d  call dword ptr [0x5ea484] __vbaFreeStrList
00561a83  add esp, 0xc 
00561a86  lea ecx, [ebp - 0x64] 
00561a89  push ecx 
00561a8a  lea edx, [ebp - 0x60] 
00561a8d  push edx 
00561a8e  push 2 
00561a90  call dword ptr [0x5ea300] __vbaFreeObjList
00561a96  add esp, 0xc 
00561a99  lea eax, [ebp - 0xc0] 
00561a9f  push eax 
00561aa0  lea ecx, [ebp - 0xb0] 
00561aa6  push ecx 
00561aa7  lea edx, [ebp - 0xa0] 
00561aad  push edx 
00561aae  lea eax, [ebp - 0x90] 
00561ab4  push eax 
00561ab5  lea ecx, [ebp - 0x80] 
00561ab8  push ecx 
00561ab9  push 5 
00561abb  call dword ptr [0x5ea2f0] __vbaFreeVarList
00561ac1  mov eax, dword ptr [0x5e136c] 
00561ac6  add esp, 0x18 
00561ac9  test eax, eax 
00561acb  jne 0x561add 
00561acd  push 0x5e136c 
00561ad2  push 0x40c8e8 
00561ad7  call dword ptr [0x5ea460] __vbaNew2
00561add  mov ebx, dword ptr [0x5e136c] 
00561ae3  xor edx, edx 
00561ae5  mov dx, word ptr [0x5e0088] 
00561aec  push 0x40e3e0 
00561af1  mov dword ptr [ebp - 0xfc], ebx 
00561af7  push edx 
00561af8  call dword ptr [0x5ea2b8] __vbaStrI2
00561afe  mov edx, eax 
00561b00  lea ecx, [ebp - 0x4c] 
00561b03  call dword ptr [0x5ea4e8] __vbaStrMove
00561b09  push eax 
00561b0a  call dword ptr [0x5ea318] __vbaStrCat
00561b10  mov edx, eax 
00561b12  lea ecx, [ebp - 0x50] 
00561b15  call dword ptr [0x5ea4e8] __vbaStrMove
00561b1b  push eax 
00561b1c  push 0x40e848 
00561b21  call dword ptr [0x5ea318] __vbaStrCat
00561b27  mov dword ptr [ebp - 0x78], eax 
00561b2a  lea eax, [ebp - 0x5c] 
00561b2d  push eax 
00561b2e  lea ecx, [ebp - 0x34] 
00561b31  mov dword ptr [ebp - 0x80], 8 
00561b38  mov ebx, dword ptr [ebx] 
00561b3a  push ecx 
00561b3b  call dword ptr [0x5ea450] __vbaI2Var
00561b41  mov ecx, dword ptr [ebp - 0x7c] 
00561b44  mov dword ptr [ebp - 0x4ac], ebx 
00561b4a  mov ebx, dword ptr [ebp - 0xfc] 
00561b50  push eax 
00561b51  mov eax, dword ptr [ebp - 0x80] 
00561b54  sub esp, 0x10 
00561b57  mov edx, esp 
00561b59  mov dword ptr [edx], eax 
00561b5b  mov eax, dword ptr [ebp - 0x78] 
00561b5e  mov dword ptr [edx + 4], ecx 
00561b61  mov ecx, dword ptr [ebp - 0x74] 
00561b64  mov dword ptr [edx + 8], eax 
00561b67  mov dword ptr [edx + 0xc], ecx 
00561b6a  mov edx, dword ptr [ebp - 0x4ac] 
00561b70  push ebx 
00561b71  call dword ptr [edx + 0x34] 
00561b74  test eax, eax 
00561b76  jge 0x561b87 
00561b78  push 0x34 
00561b7a  push 0x40c8d8 
00561b7f  push ebx 
00561b80  push eax 
00561b81  call dword ptr [0x5ea324] __vbaHresultCheckObj
00561b87  mov eax, dword ptr [esi] 
00561b89  push 0x40c928 
00561b8e  push 0 
00561b90  push 4 
00561b92  push esi 
00561b93  call dword ptr [eax + 0x3d0] 
00561b99  push eax 
00561b9a  lea ecx, [ebp - 0x60] 
00561b9d  push ecx 
00561b9e  call edi 
00561ba0  push eax 
00561ba1  lea edx, [ebp - 0x90] 
00561ba7  push edx 
00561ba8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00561bae  add esp, 0x10 
00561bb1  push eax 
00561bb2  call dword ptr [0x5ea3d4] __vbaCastObjVar
00561bb8  push eax 
00561bb9  lea eax, [ebp - 0x64] 
00561bbc  push eax 
00561bbd  call edi 
00561bbf  mov ebx, eax 
00561bc1  mov eax, dword ptr [ebp - 0x5c] 
00561bc4  mov dword ptr [ebp - 0xb8], eax 
00561bca  lea edx, [ebp - 0x68] 
00561bcd  push edx 
00561bce  lea eax, [ebp - 0xc0] 
00561bd4  push eax 
00561bd5  lea edx, [ebp - 0xb0] 
00561bdb  push edx 
00561bdc  lea eax, [ebp - 0xa0] 
00561be2  push eax 
00561be3  mov dword ptr [ebp - 0x5c], 0 
00561bea  mov dword ptr [ebp - 0xc0], 9 
00561bf4  mov dword ptr [ebp - 0xa8], 0x80020004 
00561bfe  mov dword ptr [ebp - 0xb0], 0xa 
00561c08  mov dword ptr [ebp - 0x98], 5 
00561c12  mov dword ptr [ebp - 0xa0], 2 
00561c1c  mov ecx, dword ptr [ebx] 
00561c1e  push ebx 
00561c1f  call dword ptr [ecx + 0x2c] 
00561c22  test eax, eax 
00561c24  jge 0x561c35 
00561c26  push 0x2c 
00561c28  push 0x40c928 
00561c2d  push ebx 
00561c2e  push eax 
00561c2f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00561c35  mov eax, dword ptr [ebp - 0x68] 
00561c38  push eax 
00561c39  lea ecx, [ebp - 0x48] 
00561c3c  push ecx 
00561c3d  mov dword ptr [ebp - 0x68], 0 
00561c44  call dword ptr [0x5ea478] __vbaVarSetObj
00561c4a  lea edx, [ebp - 0x50] 
00561c4d  push edx 
00561c4e  lea eax, [ebp - 0x4c] 
00561c51  push eax 
00561c52  push 2 
00561c54  call dword ptr [0x5ea484] __vbaFreeStrList
00561c5a  add esp, 0xc 
00561c5d  lea ecx, [ebp - 0x64] 
00561c60  push ecx 
00561c61  lea edx, [ebp - 0x60] 
00561c64  push edx 
00561c65  push 2 
00561c67  call dword ptr [0x5ea300] __vbaFreeObjList
00561c6d  add esp, 0xc 
00561c70  lea eax, [ebp - 0xc0] 
00561c76  push eax 
00561c77  lea ecx, [ebp - 0xb0] 
00561c7d  push ecx 
00561c7e  lea edx, [ebp - 0xa0] 
00561c84  push edx 
00561c85  lea eax, [ebp - 0x90] 
00561c8b  push eax 
00561c8c  lea ecx, [ebp - 0x80] 
00561c8f  push ecx 
00561c90  push 5 
00561c92  call dword ptr [0x5ea2f0] __vbaFreeVarList
00561c98  mov eax, dword ptr [0x5e136c] 
00561c9d  add esp, 0x18 
00561ca0  test eax, eax 
00561ca2  jne 0x561cb4 
00561ca4  push 0x5e136c 
00561ca9  push 0x40c8e8 
00561cae  call dword ptr [0x5ea460] __vbaNew2
00561cb4  mov ebx, dword ptr [0x5e136c] 
00561cba  xor edx, edx 
00561cbc  mov dx, word ptr [0x5e0088] 
00561cc3  push 0x40e3e0 
00561cc8  mov dword ptr [ebp - 0xfc], ebx 
00561cce  push edx 
00561ccf  call dword ptr [0x5ea2b8] __vbaStrI2
00561cd5  mov edx, eax 
00561cd7  lea ecx, [ebp - 0x4c] 
00561cda  call dword ptr [0x5ea4e8] __vbaStrMove
00561ce0  push eax 
00561ce1  call dword ptr [0x5ea318] __vbaStrCat
00561ce7  mov edx, eax 
00561ce9  lea ecx, [ebp - 0x50] 
00561cec  call dword ptr [0x5ea4e8] __vbaStrMove
00561cf2  push eax 
00561cf3  push 0x40e880 
00561cf8  call dword ptr [0x5ea318] __vbaStrCat
00561cfe  mov dword ptr [ebp - 0x78], eax 
00561d01  lea eax, [ebp - 0x5c] 
00561d04  push eax 
00561d05  lea ecx, [ebp - 0x34] 
00561d08  mov dword ptr [ebp - 0x80], 8 
00561d0f  mov ebx, dword ptr [ebx] 
00561d11  push ecx 
00561d12  call dword ptr [0x5ea450] __vbaI2Var
00561d18  mov ecx, dword ptr [ebp - 0x7c] 
00561d1b  mov dword ptr [ebp - 0x4b0], ebx 
00561d21  mov ebx, dword ptr [ebp - 0xfc] 
00561d27  push eax 
00561d28  mov eax, dword ptr [ebp - 0x80] 
00561d2b  sub esp, 0x10 
00561d2e  mov edx, esp 
00561d30  mov dword ptr [edx], eax 
00561d32  mov eax, dword ptr [ebp - 0x78] 
00561d35  mov dword ptr [edx + 4], ecx 
00561d38  mov ecx, dword ptr [ebp - 0x74] 
00561d3b  mov dword ptr [edx + 8], eax 
00561d3e  mov dword ptr [edx + 0xc], ecx 
00561d41  mov edx, dword ptr [ebp - 0x4b0] 
00561d47  push ebx 
00561d48  call dword ptr [edx + 0x34] 
00561d4b  test eax, eax 
00561d4d  jge 0x561d5e 
00561d4f  push 0x34 
00561d51  push 0x40c8d8 
00561d56  push ebx 
00561d57  push eax 
00561d58  call dword ptr [0x5ea324] __vbaHresultCheckObj
00561d5e  mov eax, dword ptr [esi] 
00561d60  push 0x40c928 
00561d65  push 0 
00561d67  push 4 
00561d69  push esi 
00561d6a  call dword ptr [eax + 0x3d0] 
00561d70  push eax 
00561d71  lea ecx, [ebp - 0x60] 
00561d74  push ecx 
00561d75  call edi 
00561d77  push eax 
00561d78  lea edx, [ebp - 0x90] 
00561d7e  push edx 
00561d7f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00561d85  add esp, 0x10 
00561d88  push eax 
00561d89  call dword ptr [0x5ea3d4] __vbaCastObjVar
00561d8f  push eax 
00561d90  lea eax, [ebp - 0x64] 
00561d93  push eax 
00561d94  call edi 
00561d96  mov ebx, eax 
00561d98  mov eax, dword ptr [ebp - 0x5c] 
00561d9b  mov dword ptr [ebp - 0xb8], eax 
00561da1  lea edx, [ebp - 0x68] 
00561da4  push edx 
00561da5  lea eax, [ebp - 0xc0] 
00561dab  push eax 
00561dac  lea edx, [ebp - 0xb0] 
00561db2  push edx 
00561db3  lea eax, [ebp - 0xa0] 
00561db9  push eax 
00561dba  mov dword ptr [ebp - 0x5c], 0 
00561dc1  mov dword ptr [ebp - 0xc0], 9 
00561dcb  mov dword ptr [ebp - 0xa8], 0x80020004 
00561dd5  mov dword ptr [ebp - 0xb0], 0xa 
00561ddf  mov dword ptr [ebp - 0x98], 6 
00561de9  mov dword ptr [ebp - 0xa0], 2 
00561df3  mov ecx, dword ptr [ebx] 
00561df5  push ebx 
00561df6  call dword ptr [ecx + 0x2c] 
00561df9  test eax, eax 
00561dfb  jge 0x561e0c 
00561dfd  push 0x2c 
00561dff  push 0x40c928 
00561e04  push ebx 
00561e05  push eax 
00561e06  call dword ptr [0x5ea324] __vbaHresultCheckObj
00561e0c  mov eax, dword ptr [ebp - 0x68] 
00561e0f  push eax 
00561e10  lea ecx, [ebp - 0x48] 
00561e13  push ecx 
00561e14  mov dword ptr [ebp - 0x68], 0 
00561e1b  call dword ptr [0x5ea478] __vbaVarSetObj
00561e21  lea edx, [ebp - 0x50] 
00561e24  push edx 
00561e25  lea eax, [ebp - 0x4c] 
00561e28  push eax 
00561e29  push 2 
00561e2b  call dword ptr [0x5ea484] __vbaFreeStrList
00561e31  add esp, 0xc 
00561e34  lea ecx, [ebp - 0x64] 
00561e37  push ecx 
00561e38  lea edx, [ebp - 0x60] 
00561e3b  push edx 
00561e3c  push 2 
00561e3e  call dword ptr [0x5ea300] __vbaFreeObjList
00561e44  add esp, 0xc 
00561e47  lea eax, [ebp - 0xc0] 
00561e4d  push eax 
00561e4e  lea ecx, [ebp - 0xb0] 
00561e54  push ecx 
00561e55  lea edx, [ebp - 0xa0] 
00561e5b  push edx 
00561e5c  lea eax, [ebp - 0x90] 
00561e62  push eax 
00561e63  lea ecx, [ebp - 0x80] 
00561e66  push ecx 
00561e67  push 5 
00561e69  call dword ptr [0x5ea2f0] __vbaFreeVarList
00561e6f  mov edx, dword ptr [esi] 
00561e71  add esp, 0x18 
00561e74  push esi 
00561e75  call dword ptr [edx + 0x368] 
00561e7b  push eax 
00561e7c  lea eax, [ebp - 0x5c] 
00561e7f  push eax 
00561e80  call edi 
00561e82  lea edx, [ebp - 0xf4] 
00561e88  mov ebx, eax 
00561e8a  mov ecx, dword ptr [ebx] 
00561e8c  push edx 
00561e8d  push ebx 
00561e8e  call dword ptr [ecx + 0x80] 
00561e94  test eax, eax 
00561e96  jge 0x561eaa 
00561e98  push 0x80 
00561e9d  push 0x40d8e0 
00561ea2  push ebx 
00561ea3  push eax 
00561ea4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00561eaa  mov eax, dword ptr [esi] 
00561eac  push esi 
00561ead  call dword ptr [eax + 0x368] 
00561eb3  push eax 
00561eb4  lea ecx, [ebp - 0x64] 
00561eb7  push ecx 
00561eb8  call edi 
00561eba  mov edx, dword ptr [esi] 
00561ebc  push esi 
00561ebd  mov ebx, eax 
00561ebf  call dword ptr [edx + 0x368] 
00561ec5  push eax 
00561ec6  lea eax, [ebp - 0x60] 
00561ec9  push eax 
00561eca  call edi 
00561ecc  mov ecx, dword ptr [eax] 
00561ece  lea edx, [ebp - 0xf8] 
00561ed4  push edx 
00561ed5  push eax 
00561ed6  mov dword ptr [ebp - 0x104], eax 
00561edc  call dword ptr [ecx + 0x88] 
00561ee2  test eax, eax 
00561ee4  jge 0x561efe 
00561ee6  mov ecx, dword ptr [ebp - 0x104] 
00561eec  push 0x88 
00561ef1  push 0x40d8e0 
00561ef6  push ecx 
00561ef7  push eax 
00561ef8  call dword ptr [0x5ea324] __vbaHresultCheckObj
00561efe  sub esp, 0x10 
00561f01  mov ecx, esp 
00561f03  mov eax, 4 
00561f08  mov dword ptr [ecx], eax 
00561f0a  mov eax, dword ptr [ebp - 0xec] 
00561f10  mov dword ptr [ecx + 4], eax 
00561f13  mov eax, dword ptr [ebp - 0xf8] 
00561f19  mov dword ptr [ecx + 8], eax 
00561f1c  mov eax, dword ptr [ebp - 0xe4] 
00561f22  mov dword ptr [ecx + 0xc], eax 
00561f25  sub esp, 0x10 
00561f28  mov ecx, esp 
00561f2a  mov eax, 4 
00561f2f  mov dword ptr [ecx], eax 
00561f31  mov eax, dword ptr [ebp - 0xdc] 
00561f37  mov dword ptr [ecx + 4], eax 
00561f3a  mov eax, dword ptr [ebp - 0xf4] 
00561f40  mov dword ptr [ecx + 8], eax 
00561f43  mov eax, dword ptr [ebp - 0xd4] 
00561f49  mov dword ptr [ecx + 0xc], eax 
00561f4c  sub esp, 0x10 
00561f4f  mov dword ptr [ebp - 0xd0], 2 
00561f59  mov eax, dword ptr [ebp - 0xd0] 
00561f5f  mov ecx, esp 
00561f61  mov dword ptr [ecx], eax 
00561f63  mov eax, dword ptr [ebp - 0xcc] 
00561f69  mov dword ptr [ecx + 4], eax 
00561f6c  mov dword ptr [ebp - 0xc8], 0 
00561f76  mov eax, dword ptr [ebp - 0xc8] 
00561f7c  mov edx, dword ptr [ebx] 
00561f7e  mov dword ptr [ecx + 8], eax 
00561f81  mov eax, dword ptr [ebp - 0xc4] 
00561f87  push 0 
00561f89  push ebx 
00561f8a  mov dword ptr [ecx + 0xc], eax 
00561f8d  call dword ptr [edx + 0x268] 
00561f93  test eax, eax 
00561f95  jge 0x561fa9 
00561f97  push 0x268 
00561f9c  push 0x40d8e0 
00561fa1  push ebx 
00561fa2  push eax 
00561fa3  call dword ptr [0x5ea324] __vbaHresultCheckObj
00561fa9  lea ecx, [ebp - 0x64] 
00561fac  push ecx 
00561fad  lea edx, [ebp - 0x60] 
00561fb0  push edx 
00561fb1  lea eax, [ebp - 0x5c] 
00561fb4  push eax 
00561fb5  push 3 
00561fb7  call dword ptr [0x5ea300] __vbaFreeObjList
00561fbd  mov ecx, dword ptr [esi] 
00561fbf  add esp, 0x10 
00561fc2  push esi 
00561fc3  call dword ptr [ecx + 0x368] 
00561fc9  push eax 
00561fca  lea edx, [ebp - 0x5c] 
00561fcd  push edx 
00561fce  call edi 
00561fd0  mov ebx, eax 
00561fd2  mov eax, dword ptr [ebx] 
00561fd4  push 0 
00561fd6  push ebx 
00561fd7  call dword ptr [eax + 0x9c] 
00561fdd  test eax, eax 
00561fdf  jge 0x561ff3 
00561fe1  push 0x9c 
00561fe6  push 0x40d8e0 
00561feb  push ebx 
00561fec  push eax 
00561fed  call dword ptr [0x5ea324] __vbaHresultCheckObj
00561ff3  lea ecx, [ebp - 0x5c] 
00561ff6  call dword ptr [0x5ea514] __vbaFreeObj
00561ffc  mov ecx, dword ptr [esi] 
00561ffe  push esi 
00561fff  call dword ptr [ecx + 0x364] 
00562005  push eax 
00562006  lea edx, [ebp - 0x70] 
00562009  push edx 
0056200a  call edi 
0056200c  push 0x40c928 
00562011  push 0 
00562013  push 4 
00562015  mov dword ptr [ebp - 0x10c], eax 
0056201b  mov eax, dword ptr [esi] 
0056201d  push esi 
0056201e  call dword ptr [eax + 0x3c4] 
00562024  push eax 
00562025  lea ecx, [ebp - 0x5c] 
00562028  push ecx 
00562029  call edi 
0056202b  push eax 
0056202c  lea edx, [ebp - 0x80] 
0056202f  push edx 
00562030  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00562036  add esp, 0x10 
00562039  push eax 
0056203a  call dword ptr [0x5ea3d4] __vbaCastObjVar
00562040  push eax 
00562041  lea eax, [ebp - 0x60] 
00562044  push eax 
00562045  call edi 
00562047  mov ebx, eax 
00562049  lea edx, [ebp - 0x64] 
0056204c  push edx 
0056204d  lea eax, [ebp - 0x90] 
00562053  push eax 
00562054  mov dword ptr [ebp - 0x88], 0xc 
0056205e  mov dword ptr [ebp - 0x90], 2 
00562068  mov ecx, dword ptr [ebx] 
0056206a  push ebx 
0056206b  call dword ptr [ecx + 0x24] 
0056206e  test eax, eax 
00562070  jge 0x562081 
00562072  push 0x24 
00562074  push 0x40c928 
00562079  push ebx 
0056207a  push eax 
0056207b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562081  mov eax, dword ptr [ebp - 0x64] 
00562084  mov ecx, dword ptr [eax] 
00562086  lea edx, [ebp - 0x68] 
00562089  push edx 
0056208a  push eax 
0056208b  mov ebx, eax 
0056208d  call dword ptr [ecx + 0x34] 
00562090  test eax, eax 
00562092  jge 0x5620a3 
00562094  push 0x34 
00562096  push 0x40c970 
0056209b  push ebx 
0056209c  push eax 
0056209d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005620a3  mov eax, dword ptr [ebp - 0x68] 
005620a6  mov ecx, dword ptr [ebp - 0x10c] 
005620ac  push eax 
005620ad  lea edx, [ebp - 0x6c] 
005620b0  mov dword ptr [ebp - 0x68], 0 
005620b7  mov ebx, dword ptr [ecx] 
005620b9  push edx 
005620ba  call edi 
005620bc  push eax 
005620bd  mov dword ptr [ebp - 0x4b4], ebx 
005620c3  mov ebx, dword ptr [ebp - 0x10c] 
005620c9  mov eax, dword ptr [ebp - 0x4b4] 
005620cf  push ebx 
005620d0  call dword ptr [eax + 0x5c] 
005620d3  test eax, eax 
005620d5  jge 0x5620e6 
005620d7  push 0x5c 
005620d9  push 0x40c980 
005620de  push ebx 
005620df  push eax 
005620e0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005620e6  lea ecx, [ebp - 0x70] 
005620e9  push ecx 
005620ea  lea edx, [ebp - 0x6c] 
005620ed  push edx 
005620ee  lea eax, [ebp - 0x64] 
005620f1  push eax 
005620f2  lea ecx, [ebp - 0x60] 
005620f5  push ecx 
005620f6  lea edx, [ebp - 0x5c] 
005620f9  push edx 
005620fa  push 5 
005620fc  call dword ptr [0x5ea300] __vbaFreeObjList
00562102  add esp, 0x18 
00562105  lea eax, [ebp - 0x90] 
0056210b  push eax 
0056210c  lea ecx, [ebp - 0x80] 
0056210f  push ecx 
00562110  push 2 
00562112  call dword ptr [0x5ea2f0] __vbaFreeVarList
00562118  mov edx, dword ptr [esi] 
0056211a  add esp, 0xc 
0056211d  push esi 
0056211e  call dword ptr [edx + 0x360] 
00562124  push eax 
00562125  lea eax, [ebp - 0x70] 
00562128  push eax 
00562129  call edi 
0056212b  mov ecx, dword ptr [esi] 
0056212d  push 0x40c928 
00562132  push 0 
00562134  push 4 
00562136  push esi 
00562137  mov dword ptr [ebp - 0x10c], eax 
0056213d  call dword ptr [ecx + 0x3c8] 
00562143  push eax 
00562144  lea edx, [ebp - 0x5c] 
00562147  push edx 
00562148  call edi 
0056214a  push eax 
0056214b  lea eax, [ebp - 0x80] 
0056214e  push eax 
0056214f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00562155  add esp, 0x10 
00562158  push eax 
00562159  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056215f  push eax 
00562160  lea ecx, [ebp - 0x60] 
00562163  push ecx 
00562164  call edi 
00562166  mov ebx, eax 
00562168  lea eax, [ebp - 0x64] 
0056216b  push eax 
0056216c  lea ecx, [ebp - 0x90] 
00562172  push ecx 
00562173  mov dword ptr [ebp - 0x88], 7 
0056217d  mov dword ptr [ebp - 0x90], 2 
00562187  mov edx, dword ptr [ebx] 
00562189  push ebx 
0056218a  call dword ptr [edx + 0x24] 
0056218d  test eax, eax 
0056218f  jge 0x5621a0 
00562191  push 0x24 
00562193  push 0x40c928 
00562198  push ebx 
00562199  push eax 
0056219a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005621a0  mov eax, dword ptr [ebp - 0x64] 
005621a3  mov edx, dword ptr [eax] 
005621a5  lea ecx, [ebp - 0x68] 
005621a8  push ecx 
005621a9  push eax 
005621aa  mov ebx, eax 
005621ac  call dword ptr [edx + 0x34] 
005621af  test eax, eax 
005621b1  jge 0x5621c2 
005621b3  push 0x34 
005621b5  push 0x40c970 
005621ba  push ebx 
005621bb  push eax 
005621bc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005621c2  mov eax, dword ptr [ebp - 0x68] 
005621c5  mov edx, dword ptr [ebp - 0x10c] 
005621cb  push eax 
005621cc  lea eax, [ebp - 0x6c] 
005621cf  mov dword ptr [ebp - 0x68], 0 
005621d6  mov ebx, dword ptr [edx] 
005621d8  push eax 
005621d9  call edi 
005621db  mov dword ptr [ebp - 0x4b8], ebx 
005621e1  mov ebx, dword ptr [ebp - 0x10c] 
005621e7  mov ecx, dword ptr [ebp - 0x4b8] 
005621ed  push eax 
005621ee  push ebx 
005621ef  call dword ptr [ecx + 0x5c] 
005621f2  test eax, eax 
005621f4  jge 0x562205 
005621f6  push 0x5c 
005621f8  push 0x40c980 
005621fd  push ebx 
005621fe  push eax 
005621ff  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562205  lea edx, [ebp - 0x70] 
00562208  push edx 
00562209  lea eax, [ebp - 0x6c] 
0056220c  push eax 
0056220d  lea ecx, [ebp - 0x64] 
00562210  push ecx 
00562211  lea edx, [ebp - 0x60] 
00562214  push edx 
00562215  lea eax, [ebp - 0x5c] 
00562218  push eax 
00562219  push 5 
0056221b  call dword ptr [0x5ea300] __vbaFreeObjList
00562221  add esp, 0x18 
00562224  lea ecx, [ebp - 0x90] 
0056222a  push ecx 
0056222b  lea edx, [ebp - 0x80] 
0056222e  push edx 
0056222f  push 2 
00562231  call dword ptr [0x5ea2f0] __vbaFreeVarList
00562237  mov eax, dword ptr [esi] 
00562239  add esp, 0xc 
0056223c  push esi 
0056223d  call dword ptr [eax + 0x35c] 
00562243  push eax 
00562244  lea ecx, [ebp - 0x70] 
00562247  push ecx 
00562248  call edi 
0056224a  mov edx, dword ptr [esi] 
0056224c  push 0x40c928 
00562251  push 0 
00562253  push 4 
00562255  push esi 
00562256  mov dword ptr [ebp - 0x10c], eax 
0056225c  call dword ptr [edx + 0x3c0] 
00562262  push eax 
00562263  lea eax, [ebp - 0x5c] 
00562266  push eax 
00562267  call edi 
00562269  push eax 
0056226a  lea ecx, [ebp - 0x80] 
0056226d  push ecx 
0056226e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00562274  add esp, 0x10 
00562277  push eax 
00562278  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056227e  push eax 
0056227f  lea edx, [ebp - 0x60] 
00562282  push edx 
00562283  call edi 
00562285  lea ecx, [ebp - 0x64] 
00562288  push ecx 
00562289  lea edx, [ebp - 0x90] 
0056228f  mov ebx, eax 
00562291  push edx 
00562292  mov dword ptr [ebp - 0x88], 6 
0056229c  mov dword ptr [ebp - 0x90], 2 
005622a6  mov eax, dword ptr [ebx] 
005622a8  push ebx 
005622a9  call dword ptr [eax + 0x24] 
005622ac  test eax, eax 
005622ae  jge 0x5622bf 
005622b0  push 0x24 
005622b2  push 0x40c928 
005622b7  push ebx 
005622b8  push eax 
005622b9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005622bf  mov eax, dword ptr [ebp - 0x64] 
005622c2  mov ecx, dword ptr [eax] 
005622c4  lea edx, [ebp - 0x68] 
005622c7  push edx 
005622c8  push eax 
005622c9  mov ebx, eax 
005622cb  call dword ptr [ecx + 0x34] 
005622ce  test eax, eax 
005622d0  jge 0x5622e1 
005622d2  push 0x34 
005622d4  push 0x40c970 
005622d9  push ebx 
005622da  push eax 
005622db  call dword ptr [0x5ea324] __vbaHresultCheckObj
005622e1  mov eax, dword ptr [ebp - 0x68] 
005622e4  mov ecx, dword ptr [ebp - 0x10c] 
005622ea  push eax 
005622eb  lea edx, [ebp - 0x6c] 
005622ee  mov dword ptr [ebp - 0x68], 0 
005622f5  mov ebx, dword ptr [ecx] 
005622f7  push edx 
005622f8  call edi 
005622fa  push eax 
005622fb  mov dword ptr [ebp - 0x4bc], ebx 
00562301  mov ebx, dword ptr [ebp - 0x10c] 
00562307  mov eax, dword ptr [ebp - 0x4bc] 
0056230d  push ebx 
0056230e  call dword ptr [eax + 0x5c] 
00562311  test eax, eax 
00562313  jge 0x562324 
00562315  push 0x5c 
00562317  push 0x40c980 
0056231c  push ebx 
0056231d  push eax 
0056231e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562324  lea ecx, [ebp - 0x70] 
00562327  push ecx 
00562328  lea edx, [ebp - 0x6c] 
0056232b  push edx 
0056232c  lea eax, [ebp - 0x64] 
0056232f  push eax 
00562330  lea ecx, [ebp - 0x60] 
00562333  push ecx 
00562334  lea edx, [ebp - 0x5c] 
00562337  push edx 
00562338  push 5 
0056233a  call dword ptr [0x5ea300] __vbaFreeObjList
00562340  add esp, 0x18 
00562343  lea eax, [ebp - 0x90] 
00562349  push eax 
0056234a  lea ecx, [ebp - 0x80] 
0056234d  push ecx 
0056234e  push 2 
00562350  call dword ptr [0x5ea2f0] __vbaFreeVarList
00562356  mov edx, dword ptr [esi] 
00562358  add esp, 0xc 
0056235b  push esi 
0056235c  call dword ptr [edx + 0x358] 
00562362  push eax 
00562363  lea eax, [ebp - 0x70] 
00562366  push eax 
00562367  call edi 
00562369  mov ecx, dword ptr [esi] 
0056236b  push 0x40c928 
00562370  push 0 
00562372  push 4 
00562374  push esi 
00562375  mov dword ptr [ebp - 0x10c], eax 
0056237b  call dword ptr [ecx + 0x3bc] 
00562381  push eax 
00562382  lea edx, [ebp - 0x5c] 
00562385  push edx 
00562386  call edi 
00562388  push eax 
00562389  lea eax, [ebp - 0x80] 
0056238c  push eax 
0056238d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00562393  add esp, 0x10 
00562396  push eax 
00562397  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056239d  push eax 
0056239e  lea ecx, [ebp - 0x60] 
005623a1  push ecx 
005623a2  call edi 
005623a4  mov ebx, eax 
005623a6  lea eax, [ebp - 0x64] 
005623a9  push eax 
005623aa  lea ecx, [ebp - 0x90] 
005623b0  push ecx 
005623b1  mov dword ptr [ebp - 0x88], 6 
005623bb  mov dword ptr [ebp - 0x90], 2 
005623c5  mov edx, dword ptr [ebx] 
005623c7  push ebx 
005623c8  call dword ptr [edx + 0x24] 
005623cb  test eax, eax 
005623cd  jge 0x5623de 
005623cf  push 0x24 
005623d1  push 0x40c928 
005623d6  push ebx 
005623d7  push eax 
005623d8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005623de  mov eax, dword ptr [ebp - 0x64] 
005623e1  mov edx, dword ptr [eax] 
005623e3  lea ecx, [ebp - 0x68] 
005623e6  push ecx 
005623e7  push eax 
005623e8  mov ebx, eax 
005623ea  call dword ptr [edx + 0x34] 
005623ed  test eax, eax 
005623ef  jge 0x562400 
005623f1  push 0x34 
005623f3  push 0x40c970 
005623f8  push ebx 
005623f9  push eax 
005623fa  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562400  mov eax, dword ptr [ebp - 0x68] 
00562403  mov edx, dword ptr [ebp - 0x10c] 
00562409  push eax 
0056240a  lea eax, [ebp - 0x6c] 
0056240d  mov dword ptr [ebp - 0x68], 0 
00562414  mov ebx, dword ptr [edx] 
00562416  push eax 
00562417  call edi 
00562419  mov dword ptr [ebp - 0x4c0], ebx 
0056241f  mov ebx, dword ptr [ebp - 0x10c] 
00562425  mov ecx, dword ptr [ebp - 0x4c0] 
0056242b  push eax 
0056242c  push ebx 
0056242d  call dword ptr [ecx + 0x5c] 
00562430  test eax, eax 
00562432  jge 0x562443 
00562434  push 0x5c 
00562436  push 0x40c980 
0056243b  push ebx 
0056243c  push eax 
0056243d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562443  lea edx, [ebp - 0x70] 
00562446  push edx 
00562447  lea eax, [ebp - 0x6c] 
0056244a  push eax 
0056244b  lea ecx, [ebp - 0x64] 
0056244e  push ecx 
0056244f  lea edx, [ebp - 0x60] 
00562452  push edx 
00562453  lea eax, [ebp - 0x5c] 
00562456  push eax 
00562457  push 5 
00562459  call dword ptr [0x5ea300] __vbaFreeObjList
0056245f  add esp, 0x18 
00562462  lea ecx, [ebp - 0x90] 
00562468  push ecx 
00562469  lea edx, [ebp - 0x80] 
0056246c  push edx 
0056246d  push 2 
0056246f  call dword ptr [0x5ea2f0] __vbaFreeVarList
00562475  mov eax, dword ptr [esi] 
00562477  add esp, 0xc 
0056247a  push esi 
0056247b  call dword ptr [eax + 0x354] 
00562481  push eax 
00562482  lea ecx, [ebp - 0x70] 
00562485  push ecx 
00562486  call edi 
00562488  mov edx, dword ptr [esi] 
0056248a  push 0x40c928 
0056248f  push 0 
00562491  push 4 
00562493  push esi 
00562494  mov dword ptr [ebp - 0x10c], eax 
0056249a  call dword ptr [edx + 0x3b8] 
005624a0  push eax 
005624a1  lea eax, [ebp - 0x5c] 
005624a4  push eax 
005624a5  call edi 
005624a7  push eax 
005624a8  lea ecx, [ebp - 0x80] 
005624ab  push ecx 
005624ac  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005624b2  add esp, 0x10 
005624b5  push eax 
005624b6  call dword ptr [0x5ea3d4] __vbaCastObjVar
005624bc  push eax 
005624bd  lea edx, [ebp - 0x60] 
005624c0  push edx 
005624c1  call edi 
005624c3  lea ecx, [ebp - 0x64] 
005624c6  push ecx 
005624c7  lea edx, [ebp - 0x90] 
005624cd  mov ebx, eax 
005624cf  push edx 
005624d0  mov dword ptr [ebp - 0x88], 6 
005624da  mov dword ptr [ebp - 0x90], 2 
005624e4  mov eax, dword ptr [ebx] 
005624e6  push ebx 
005624e7  call dword ptr [eax + 0x24] 
005624ea  test eax, eax 
005624ec  jge 0x5624fd 
005624ee  push 0x24 
005624f0  push 0x40c928 
005624f5  push ebx 
005624f6  push eax 
005624f7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005624fd  mov eax, dword ptr [ebp - 0x64] 
00562500  mov ecx, dword ptr [eax] 
00562502  lea edx, [ebp - 0x68] 
00562505  push edx 
00562506  push eax 
00562507  mov ebx, eax 
00562509  call dword ptr [ecx + 0x34] 
0056250c  test eax, eax 
0056250e  jge 0x56251f 
00562510  push 0x34 
00562512  push 0x40c970 
00562517  push ebx 
00562518  push eax 
00562519  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056251f  mov eax, dword ptr [ebp - 0x68] 
00562522  mov ecx, dword ptr [ebp - 0x10c] 
00562528  push eax 
00562529  lea edx, [ebp - 0x6c] 
0056252c  mov dword ptr [ebp - 0x68], 0 
00562533  mov ebx, dword ptr [ecx] 
00562535  push edx 
00562536  call edi 
00562538  push eax 
00562539  mov dword ptr [ebp - 0x4c4], ebx 
0056253f  mov ebx, dword ptr [ebp - 0x10c] 
00562545  mov eax, dword ptr [ebp - 0x4c4] 
0056254b  push ebx 
0056254c  call dword ptr [eax + 0x5c] 
0056254f  test eax, eax 
00562551  jge 0x562562 
00562553  push 0x5c 
00562555  push 0x40c980 
0056255a  push ebx 
0056255b  push eax 
0056255c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562562  lea ecx, [ebp - 0x70] 
00562565  push ecx 
00562566  lea edx, [ebp - 0x6c] 
00562569  push edx 
0056256a  lea eax, [ebp - 0x64] 
0056256d  push eax 
0056256e  lea ecx, [ebp - 0x60] 
00562571  push ecx 
00562572  lea edx, [ebp - 0x5c] 
00562575  push edx 
00562576  push 5 
00562578  call dword ptr [0x5ea300] __vbaFreeObjList
0056257e  add esp, 0x18 
00562581  lea eax, [ebp - 0x90] 
00562587  push eax 
00562588  lea ecx, [ebp - 0x80] 
0056258b  push ecx 
0056258c  push 2 
0056258e  call dword ptr [0x5ea2f0] __vbaFreeVarList
00562594  mov edx, dword ptr [esi] 
00562596  add esp, 0xc 
00562599  push esi 
0056259a  call dword ptr [edx + 0x350] 
005625a0  push eax 
005625a1  lea eax, [ebp - 0x70] 
005625a4  push eax 
005625a5  call edi 
005625a7  mov ecx, dword ptr [esi] 
005625a9  push 0x40c928 
005625ae  push 0 
005625b0  push 4 
005625b2  push esi 
005625b3  mov dword ptr [ebp - 0x10c], eax 
005625b9  call dword ptr [ecx + 0x3b4] 
005625bf  push eax 
005625c0  lea edx, [ebp - 0x5c] 
005625c3  push edx 
005625c4  call edi 
005625c6  push eax 
005625c7  lea eax, [ebp - 0x80] 
005625ca  push eax 
005625cb  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005625d1  add esp, 0x10 
005625d4  push eax 
005625d5  call dword ptr [0x5ea3d4] __vbaCastObjVar
005625db  push eax 
005625dc  lea ecx, [ebp - 0x60] 
005625df  push ecx 
005625e0  call edi 
005625e2  mov ebx, eax 
005625e4  lea eax, [ebp - 0x64] 
005625e7  push eax 
005625e8  lea ecx, [ebp - 0x90] 
005625ee  push ecx 
005625ef  mov dword ptr [ebp - 0x88], 6 
005625f9  mov dword ptr [ebp - 0x90], 2 
00562603  mov edx, dword ptr [ebx] 
00562605  push ebx 
00562606  call dword ptr [edx + 0x24] 
00562609  test eax, eax 
0056260b  jge 0x56261c 
0056260d  push 0x24 
0056260f  push 0x40c928 
00562614  push ebx 
00562615  push eax 
00562616  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056261c  mov eax, dword ptr [ebp - 0x64] 
0056261f  mov edx, dword ptr [eax] 
00562621  lea ecx, [ebp - 0x68] 
00562624  push ecx 
00562625  push eax 
00562626  mov ebx, eax 
00562628  call dword ptr [edx + 0x34] 
0056262b  test eax, eax 
0056262d  jge 0x56263e 
0056262f  push 0x34 
00562631  push 0x40c970 
00562636  push ebx 
00562637  push eax 
00562638  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056263e  mov eax, dword ptr [ebp - 0x68] 
00562641  mov edx, dword ptr [ebp - 0x10c] 
00562647  push eax 
00562648  lea eax, [ebp - 0x6c] 
0056264b  mov dword ptr [ebp - 0x68], 0 
00562652  mov ebx, dword ptr [edx] 
00562654  push eax 
00562655  call edi 
00562657  mov dword ptr [ebp - 0x4c8], ebx 
0056265d  mov ebx, dword ptr [ebp - 0x10c] 
00562663  mov ecx, dword ptr [ebp - 0x4c8] 
00562669  push eax 
0056266a  push ebx 
0056266b  call dword ptr [ecx + 0x5c] 
0056266e  test eax, eax 
00562670  jge 0x562681 
00562672  push 0x5c 
00562674  push 0x40c980 
00562679  push ebx 
0056267a  push eax 
0056267b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562681  lea edx, [ebp - 0x70] 
00562684  push edx 
00562685  lea eax, [ebp - 0x6c] 
00562688  push eax 
00562689  lea ecx, [ebp - 0x64] 
0056268c  push ecx 
0056268d  lea edx, [ebp - 0x60] 
00562690  push edx 
00562691  lea eax, [ebp - 0x5c] 
00562694  push eax 
00562695  push 5 
00562697  call dword ptr [0x5ea300] __vbaFreeObjList
0056269d  add esp, 0x18 
005626a0  lea ecx, [ebp - 0x90] 
005626a6  push ecx 
005626a7  lea edx, [ebp - 0x80] 
005626aa  push edx 
005626ab  push 2 
005626ad  call dword ptr [0x5ea2f0] __vbaFreeVarList
005626b3  mov eax, dword ptr [esi] 
005626b5  add esp, 0xc 
005626b8  push esi 
005626b9  call dword ptr [eax + 0x32c] 
005626bf  push eax 
005626c0  lea ecx, [ebp - 0x70] 
005626c3  push ecx 
005626c4  call edi 
005626c6  mov edx, dword ptr [esi] 
005626c8  push 0x40c928 
005626cd  push 0 
005626cf  push 4 
005626d1  push esi 
005626d2  mov dword ptr [ebp - 0x10c], eax 
005626d8  call dword ptr [edx + 0x3a8] 
005626de  push eax 
005626df  lea eax, [ebp - 0x5c] 
005626e2  push eax 
005626e3  call edi 
005626e5  push eax 
005626e6  lea ecx, [ebp - 0x80] 
005626e9  push ecx 
005626ea  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005626f0  add esp, 0x10 
005626f3  push eax 
005626f4  call dword ptr [0x5ea3d4] __vbaCastObjVar
005626fa  push eax 
005626fb  lea edx, [ebp - 0x60] 
005626fe  push edx 
005626ff  call edi 
00562701  lea ecx, [ebp - 0x64] 
00562704  push ecx 
00562705  lea edx, [ebp - 0x90] 
0056270b  mov ebx, eax 
0056270d  push edx 
0056270e  mov dword ptr [ebp - 0x88], 0xa 
00562718  mov dword ptr [ebp - 0x90], 2 
00562722  mov eax, dword ptr [ebx] 
00562724  push ebx 
00562725  call dword ptr [eax + 0x24] 
00562728  test eax, eax 
0056272a  jge 0x56273b 
0056272c  push 0x24 
0056272e  push 0x40c928 
00562733  push ebx 
00562734  push eax 
00562735  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056273b  mov eax, dword ptr [ebp - 0x64] 
0056273e  mov ecx, dword ptr [eax] 
00562740  lea edx, [ebp - 0x68] 
00562743  push edx 
00562744  push eax 
00562745  mov ebx, eax 
00562747  call dword ptr [ecx + 0x34] 
0056274a  test eax, eax 
0056274c  jge 0x56275d 
0056274e  push 0x34 
00562750  push 0x40c970 
00562755  push ebx 
00562756  push eax 
00562757  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056275d  mov eax, dword ptr [ebp - 0x68] 
00562760  mov ecx, dword ptr [ebp - 0x10c] 
00562766  push eax 
00562767  lea edx, [ebp - 0x6c] 
0056276a  mov dword ptr [ebp - 0x68], 0 
00562771  mov ebx, dword ptr [ecx] 
00562773  push edx 
00562774  call edi 
00562776  push eax 
00562777  mov dword ptr [ebp - 0x4cc], ebx 
0056277d  mov ebx, dword ptr [ebp - 0x10c] 
00562783  mov eax, dword ptr [ebp - 0x4cc] 
00562789  push ebx 
0056278a  call dword ptr [eax + 0x5c] 
0056278d  test eax, eax 
0056278f  jge 0x5627a0 
00562791  push 0x5c 
00562793  push 0x40c980 
00562798  push ebx 
00562799  push eax 
0056279a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005627a0  lea ecx, [ebp - 0x70] 
005627a3  push ecx 
005627a4  lea edx, [ebp - 0x6c] 
005627a7  push edx 
005627a8  lea eax, [ebp - 0x64] 
005627ab  push eax 
005627ac  lea ecx, [ebp - 0x60] 
005627af  push ecx 
005627b0  lea edx, [ebp - 0x5c] 
005627b3  push edx 
005627b4  push 5 
005627b6  call dword ptr [0x5ea300] __vbaFreeObjList
005627bc  add esp, 0x18 
005627bf  lea eax, [ebp - 0x90] 
005627c5  push eax 
005627c6  lea ecx, [ebp - 0x80] 
005627c9  push ecx 
005627ca  push 2 
005627cc  call dword ptr [0x5ea2f0] __vbaFreeVarList
005627d2  mov edx, dword ptr [esi] 
005627d4  add esp, 0xc 
005627d7  push esi 
005627d8  call dword ptr [edx + 0x34c] 
005627de  push eax 
005627df  lea eax, [ebp - 0x70] 
005627e2  push eax 
005627e3  call edi 
005627e5  mov ecx, dword ptr [esi] 
005627e7  push 0x40c928 
005627ec  push 0 
005627ee  push 4 
005627f0  push esi 
005627f1  mov dword ptr [ebp - 0x10c], eax 
005627f7  call dword ptr [ecx + 0x3c4] 
005627fd  push eax 
005627fe  lea edx, [ebp - 0x5c] 
00562801  push edx 
00562802  call edi 
00562804  push eax 
00562805  lea eax, [ebp - 0x80] 
00562808  push eax 
00562809  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056280f  add esp, 0x10 
00562812  push eax 
00562813  call dword ptr [0x5ea3d4] __vbaCastObjVar
00562819  push eax 
0056281a  lea ecx, [ebp - 0x60] 
0056281d  push ecx 
0056281e  call edi 
00562820  mov ebx, eax 
00562822  lea eax, [ebp - 0x64] 
00562825  push eax 
00562826  lea ecx, [ebp - 0x90] 
0056282c  push ecx 
0056282d  mov dword ptr [ebp - 0x88], 5 
00562837  mov dword ptr [ebp - 0x90], 2 
00562841  mov edx, dword ptr [ebx] 
00562843  push ebx 
00562844  call dword ptr [edx + 0x24] 
00562847  test eax, eax 
00562849  jge 0x56285a 
0056284b  push 0x24 
0056284d  push 0x40c928 
00562852  push ebx 
00562853  push eax 
00562854  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056285a  mov eax, dword ptr [ebp - 0x64] 
0056285d  mov edx, dword ptr [eax] 
0056285f  lea ecx, [ebp - 0x68] 
00562862  push ecx 
00562863  push eax 
00562864  mov ebx, eax 
00562866  call dword ptr [edx + 0x34] 
00562869  test eax, eax 
0056286b  jge 0x56287c 
0056286d  push 0x34 
0056286f  push 0x40c970 
00562874  push ebx 
00562875  push eax 
00562876  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056287c  mov eax, dword ptr [ebp - 0x68] 
0056287f  mov edx, dword ptr [ebp - 0x10c] 
00562885  push eax 
00562886  lea eax, [ebp - 0x6c] 
00562889  mov dword ptr [ebp - 0x68], 0 
00562890  mov ebx, dword ptr [edx] 
00562892  push eax 
00562893  call edi 
00562895  mov dword ptr [ebp - 0x4d0], ebx 
0056289b  mov ebx, dword ptr [ebp - 0x10c] 
005628a1  mov ecx, dword ptr [ebp - 0x4d0] 
005628a7  push eax 
005628a8  push ebx 
005628a9  call dword ptr [ecx + 0x5c] 
005628ac  test eax, eax 
005628ae  jge 0x5628bf 
005628b0  push 0x5c 
005628b2  push 0x40c980 
005628b7  push ebx 
005628b8  push eax 
005628b9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005628bf  lea edx, [ebp - 0x70] 
005628c2  push edx 
005628c3  lea eax, [ebp - 0x6c] 
005628c6  push eax 
005628c7  lea ecx, [ebp - 0x64] 
005628ca  push ecx 
005628cb  lea edx, [ebp - 0x60] 
005628ce  push edx 
005628cf  lea eax, [ebp - 0x5c] 
005628d2  push eax 
005628d3  push 5 
005628d5  call dword ptr [0x5ea300] __vbaFreeObjList
005628db  add esp, 0x18 
005628de  lea ecx, [ebp - 0x90] 
005628e4  push ecx 
005628e5  lea edx, [ebp - 0x80] 
005628e8  push edx 
005628e9  push 2 
005628eb  call dword ptr [0x5ea2f0] __vbaFreeVarList
005628f1  mov eax, dword ptr [esi] 
005628f3  add esp, 0xc 
005628f6  push esi 
005628f7  call dword ptr [eax + 0x348] 
005628fd  push eax 
005628fe  lea ecx, [ebp - 0x70] 
00562901  push ecx 
00562902  call edi 
00562904  mov edx, dword ptr [esi] 
00562906  push 0x40c928 
0056290b  push 0 
0056290d  push 4 
0056290f  push esi 
00562910  mov dword ptr [ebp - 0x10c], eax 
00562916  call dword ptr [edx + 0x3c8] 
0056291c  push eax 
0056291d  lea eax, [ebp - 0x5c] 
00562920  push eax 
00562921  call edi 
00562923  push eax 
00562924  lea ecx, [ebp - 0x80] 
00562927  push ecx 
00562928  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056292e  add esp, 0x10 
00562931  push eax 
00562932  call dword ptr [0x5ea3d4] __vbaCastObjVar
00562938  push eax 
00562939  lea edx, [ebp - 0x60] 
0056293c  push edx 
0056293d  call edi 
0056293f  lea ecx, [ebp - 0x64] 
00562942  push ecx 
00562943  lea edx, [ebp - 0x90] 
00562949  mov ebx, eax 
0056294b  push edx 
0056294c  mov dword ptr [ebp - 0x88], 9 
00562956  mov dword ptr [ebp - 0x90], 2 
00562960  mov eax, dword ptr [ebx] 
00562962  push ebx 
00562963  call dword ptr [eax + 0x24] 
00562966  test eax, eax 
00562968  jge 0x562979 
0056296a  push 0x24 
0056296c  push 0x40c928 
00562971  push ebx 
00562972  push eax 
00562973  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562979  mov eax, dword ptr [ebp - 0x64] 
0056297c  mov ecx, dword ptr [eax] 
0056297e  lea edx, [ebp - 0x68] 
00562981  push edx 
00562982  push eax 
00562983  mov ebx, eax 
00562985  call dword ptr [ecx + 0x34] 
00562988  test eax, eax 
0056298a  jge 0x56299b 
0056298c  push 0x34 
0056298e  push 0x40c970 
00562993  push ebx 
00562994  push eax 
00562995  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056299b  mov eax, dword ptr [ebp - 0x68] 
0056299e  mov ecx, dword ptr [ebp - 0x10c] 
005629a4  push eax 
005629a5  lea edx, [ebp - 0x6c] 
005629a8  mov dword ptr [ebp - 0x68], 0 
005629af  mov ebx, dword ptr [ecx] 
005629b1  push edx 
005629b2  call edi 
005629b4  push eax 
005629b5  mov dword ptr [ebp - 0x4d4], ebx 
005629bb  mov ebx, dword ptr [ebp - 0x10c] 
005629c1  mov eax, dword ptr [ebp - 0x4d4] 
005629c7  push ebx 
005629c8  call dword ptr [eax + 0x5c] 
005629cb  test eax, eax 
005629cd  jge 0x5629de 
005629cf  push 0x5c 
005629d1  push 0x40c980 
005629d6  push ebx 
005629d7  push eax 
005629d8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005629de  lea ecx, [ebp - 0x70] 
005629e1  push ecx 
005629e2  lea edx, [ebp - 0x6c] 
005629e5  push edx 
005629e6  lea eax, [ebp - 0x64] 
005629e9  push eax 
005629ea  lea ecx, [ebp - 0x60] 
005629ed  push ecx 
005629ee  lea edx, [ebp - 0x5c] 
005629f1  push edx 
005629f2  push 5 
005629f4  call dword ptr [0x5ea300] __vbaFreeObjList
005629fa  add esp, 0x18 
005629fd  lea eax, [ebp - 0x90] 
00562a03  push eax 
00562a04  lea ecx, [ebp - 0x80] 
00562a07  push ecx 
00562a08  push 2 
00562a0a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00562a10  mov edx, dword ptr [esi] 
00562a12  add esp, 0xc 
00562a15  push esi 
00562a16  call dword ptr [edx + 0x344] 
00562a1c  push eax 
00562a1d  lea eax, [ebp - 0x70] 
00562a20  push eax 
00562a21  call edi 
00562a23  mov ecx, dword ptr [esi] 
00562a25  push 0x40c928 
00562a2a  push 0 
00562a2c  push 4 
00562a2e  push esi 
00562a2f  mov dword ptr [ebp - 0x10c], eax 
00562a35  call dword ptr [ecx + 0x3c0] 
00562a3b  push eax 
00562a3c  lea edx, [ebp - 0x5c] 
00562a3f  push edx 
00562a40  call edi 
00562a42  push eax 
00562a43  lea eax, [ebp - 0x80] 
00562a46  push eax 
00562a47  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00562a4d  add esp, 0x10 
00562a50  push eax 
00562a51  call dword ptr [0x5ea3d4] __vbaCastObjVar
00562a57  push eax 
00562a58  lea ecx, [ebp - 0x60] 
00562a5b  push ecx 
00562a5c  call edi 
00562a5e  mov ebx, eax 
00562a60  lea eax, [ebp - 0x64] 
00562a63  push eax 
00562a64  lea ecx, [ebp - 0x90] 
00562a6a  push ecx 
00562a6b  mov dword ptr [ebp - 0x88], 8 
00562a75  mov dword ptr [ebp - 0x90], 2 
00562a7f  mov edx, dword ptr [ebx] 
00562a81  push ebx 
00562a82  call dword ptr [edx + 0x24] 
00562a85  test eax, eax 
00562a87  jge 0x562a98 
00562a89  push 0x24 
00562a8b  push 0x40c928 
00562a90  push ebx 
00562a91  push eax 
00562a92  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562a98  mov eax, dword ptr [ebp - 0x64] 
00562a9b  mov edx, dword ptr [eax] 
00562a9d  lea ecx, [ebp - 0x68] 
00562aa0  push ecx 
00562aa1  push eax 
00562aa2  mov ebx, eax 
00562aa4  call dword ptr [edx + 0x34] 
00562aa7  test eax, eax 
00562aa9  jge 0x562aba 
00562aab  push 0x34 
00562aad  push 0x40c970 
00562ab2  push ebx 
00562ab3  push eax 
00562ab4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562aba  mov eax, dword ptr [ebp - 0x68] 
00562abd  mov edx, dword ptr [ebp - 0x10c] 
00562ac3  push eax 
00562ac4  lea eax, [ebp - 0x6c] 
00562ac7  mov dword ptr [ebp - 0x68], 0 
00562ace  mov ebx, dword ptr [edx] 
00562ad0  push eax 
00562ad1  call edi 
00562ad3  mov dword ptr [ebp - 0x4d8], ebx 
00562ad9  mov ebx, dword ptr [ebp - 0x10c] 
00562adf  mov ecx, dword ptr [ebp - 0x4d8] 
00562ae5  push eax 
00562ae6  push ebx 
00562ae7  call dword ptr [ecx + 0x5c] 
00562aea  test eax, eax 
00562aec  jge 0x562afd 
00562aee  push 0x5c 
00562af0  push 0x40c980 
00562af5  push ebx 
00562af6  push eax 
00562af7  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562afd  lea edx, [ebp - 0x70] 
00562b00  push edx 
00562b01  lea eax, [ebp - 0x6c] 
00562b04  push eax 
00562b05  lea ecx, [ebp - 0x64] 
00562b08  push ecx 
00562b09  lea edx, [ebp - 0x60] 
00562b0c  push edx 
00562b0d  lea eax, [ebp - 0x5c] 
00562b10  push eax 
00562b11  push 5 
00562b13  call dword ptr [0x5ea300] __vbaFreeObjList
00562b19  add esp, 0x18 
00562b1c  lea ecx, [ebp - 0x90] 
00562b22  push ecx 
00562b23  lea edx, [ebp - 0x80] 
00562b26  push edx 
00562b27  push 2 
00562b29  call dword ptr [0x5ea2f0] __vbaFreeVarList
00562b2f  mov eax, dword ptr [esi] 
00562b31  add esp, 0xc 
00562b34  push esi 
00562b35  call dword ptr [eax + 0x340] 
00562b3b  push eax 
00562b3c  lea ecx, [ebp - 0x70] 
00562b3f  push ecx 
00562b40  call edi 
00562b42  mov edx, dword ptr [esi] 
00562b44  push 0x40c928 
00562b49  push 0 
00562b4b  push 4 
00562b4d  push esi 
00562b4e  mov dword ptr [ebp - 0x10c], eax 
00562b54  call dword ptr [edx + 0x3bc] 
00562b5a  push eax 
00562b5b  lea eax, [ebp - 0x5c] 
00562b5e  push eax 
00562b5f  call edi 
00562b61  push eax 
00562b62  lea ecx, [ebp - 0x80] 
00562b65  push ecx 
00562b66  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00562b6c  add esp, 0x10 
00562b6f  push eax 
00562b70  call dword ptr [0x5ea3d4] __vbaCastObjVar
00562b76  push eax 
00562b77  lea edx, [ebp - 0x60] 
00562b7a  push edx 
00562b7b  call edi 
00562b7d  lea ecx, [ebp - 0x64] 
00562b80  push ecx 
00562b81  lea edx, [ebp - 0x90] 
00562b87  mov ebx, eax 
00562b89  push edx 
00562b8a  mov dword ptr [ebp - 0x88], 8 
00562b94  mov dword ptr [ebp - 0x90], 2 
00562b9e  mov eax, dword ptr [ebx] 
00562ba0  push ebx 
00562ba1  call dword ptr [eax + 0x24] 
00562ba4  test eax, eax 
00562ba6  jge 0x562bb7 
00562ba8  push 0x24 
00562baa  push 0x40c928 
00562baf  push ebx 
00562bb0  push eax 
00562bb1  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562bb7  mov eax, dword ptr [ebp - 0x64] 
00562bba  mov ecx, dword ptr [eax] 
00562bbc  lea edx, [ebp - 0x68] 
00562bbf  push edx 
00562bc0  push eax 
00562bc1  mov ebx, eax 
00562bc3  call dword ptr [ecx + 0x34] 
00562bc6  test eax, eax 
00562bc8  jge 0x562bd9 
00562bca  push 0x34 
00562bcc  push 0x40c970 
00562bd1  push ebx 
00562bd2  push eax 
00562bd3  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562bd9  mov eax, dword ptr [ebp - 0x68] 
00562bdc  mov ecx, dword ptr [ebp - 0x10c] 
00562be2  push eax 
00562be3  lea edx, [ebp - 0x6c] 
00562be6  mov dword ptr [ebp - 0x68], 0 
00562bed  mov ebx, dword ptr [ecx] 
00562bef  push edx 
00562bf0  call edi 
00562bf2  push eax 
00562bf3  mov dword ptr [ebp - 0x4dc], ebx 
00562bf9  mov ebx, dword ptr [ebp - 0x10c] 
00562bff  mov eax, dword ptr [ebp - 0x4dc] 
00562c05  push ebx 
00562c06  call dword ptr [eax + 0x5c] 
00562c09  test eax, eax 
00562c0b  jge 0x562c1c 
00562c0d  push 0x5c 
00562c0f  push 0x40c980 
00562c14  push ebx 
00562c15  push eax 
00562c16  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562c1c  lea ecx, [ebp - 0x70] 
00562c1f  push ecx 
00562c20  lea edx, [ebp - 0x6c] 
00562c23  push edx 
00562c24  lea eax, [ebp - 0x64] 
00562c27  push eax 
00562c28  lea ecx, [ebp - 0x60] 
00562c2b  push ecx 
00562c2c  lea edx, [ebp - 0x5c] 
00562c2f  push edx 
00562c30  push 5 
00562c32  call dword ptr [0x5ea300] __vbaFreeObjList
00562c38  add esp, 0x18 
00562c3b  lea eax, [ebp - 0x90] 
00562c41  push eax 
00562c42  lea ecx, [ebp - 0x80] 
00562c45  push ecx 
00562c46  push 2 
00562c48  call dword ptr [0x5ea2f0] __vbaFreeVarList
00562c4e  mov edx, dword ptr [esi] 
00562c50  add esp, 0xc 
00562c53  push esi 
00562c54  call dword ptr [edx + 0x33c] 
00562c5a  push eax 
00562c5b  lea eax, [ebp - 0x70] 
00562c5e  push eax 
00562c5f  call edi 
00562c61  mov ecx, dword ptr [esi] 
00562c63  push 0x40c928 
00562c68  push 0 
00562c6a  push 4 
00562c6c  push esi 
00562c6d  mov dword ptr [ebp - 0x10c], eax 
00562c73  call dword ptr [ecx + 0x3b8] 
00562c79  push eax 
00562c7a  lea edx, [ebp - 0x5c] 
00562c7d  push edx 
00562c7e  call edi 
00562c80  push eax 
00562c81  lea eax, [ebp - 0x80] 
00562c84  push eax 
00562c85  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00562c8b  add esp, 0x10 
00562c8e  push eax 
00562c8f  call dword ptr [0x5ea3d4] __vbaCastObjVar
00562c95  push eax 
00562c96  lea ecx, [ebp - 0x60] 
00562c99  push ecx 
00562c9a  call edi 
00562c9c  mov ebx, eax 
00562c9e  lea eax, [ebp - 0x64] 
00562ca1  push eax 
00562ca2  lea ecx, [ebp - 0x90] 
00562ca8  push ecx 
00562ca9  mov dword ptr [ebp - 0x88], 8 
00562cb3  mov dword ptr [ebp - 0x90], 2 
00562cbd  mov edx, dword ptr [ebx] 
00562cbf  push ebx 
00562cc0  call dword ptr [edx + 0x24] 
00562cc3  test eax, eax 
00562cc5  jge 0x562cd6 
00562cc7  push 0x24 
00562cc9  push 0x40c928 
00562cce  push ebx 
00562ccf  push eax 
00562cd0  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562cd6  mov eax, dword ptr [ebp - 0x64] 
00562cd9  mov edx, dword ptr [eax] 
00562cdb  lea ecx, [ebp - 0x68] 
00562cde  push ecx 
00562cdf  push eax 
00562ce0  mov ebx, eax 
00562ce2  call dword ptr [edx + 0x34] 
00562ce5  test eax, eax 
00562ce7  jge 0x562cf8 
00562ce9  push 0x34 
00562ceb  push 0x40c970 
00562cf0  push ebx 
00562cf1  push eax 
00562cf2  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562cf8  mov eax, dword ptr [ebp - 0x68] 
00562cfb  mov edx, dword ptr [ebp - 0x10c] 
00562d01  push eax 
00562d02  lea eax, [ebp - 0x6c] 
00562d05  mov dword ptr [ebp - 0x68], 0 
00562d0c  mov ebx, dword ptr [edx] 
00562d0e  push eax 
00562d0f  call edi 
00562d11  mov dword ptr [ebp - 0x4e0], ebx 
00562d17  mov ebx, dword ptr [ebp - 0x10c] 
00562d1d  mov ecx, dword ptr [ebp - 0x4e0] 
00562d23  push eax 
00562d24  push ebx 
00562d25  call dword ptr [ecx + 0x5c] 
00562d28  test eax, eax 
00562d2a  jge 0x562d3b 
00562d2c  push 0x5c 
00562d2e  push 0x40c980 
00562d33  push ebx 
00562d34  push eax 
00562d35  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562d3b  lea edx, [ebp - 0x70] 
00562d3e  push edx 
00562d3f  lea eax, [ebp - 0x6c] 
00562d42  push eax 
00562d43  lea ecx, [ebp - 0x64] 
00562d46  push ecx 
00562d47  lea edx, [ebp - 0x60] 
00562d4a  push edx 
00562d4b  lea eax, [ebp - 0x5c] 
00562d4e  push eax 
00562d4f  push 5 
00562d51  call dword ptr [0x5ea300] __vbaFreeObjList
00562d57  add esp, 0x18 
00562d5a  lea ecx, [ebp - 0x90] 
00562d60  push ecx 
00562d61  lea edx, [ebp - 0x80] 
00562d64  push edx 
00562d65  push 2 
00562d67  call dword ptr [0x5ea2f0] __vbaFreeVarList
00562d6d  mov eax, dword ptr [esi] 
00562d6f  add esp, 0xc 
00562d72  push esi 
00562d73  call dword ptr [eax + 0x338] 
00562d79  push eax 
00562d7a  lea ecx, [ebp - 0x70] 
00562d7d  push ecx 
00562d7e  call edi 
00562d80  mov edx, dword ptr [esi] 
00562d82  push 0x40c928 
00562d87  push 0 
00562d89  push 4 
00562d8b  push esi 
00562d8c  mov dword ptr [ebp - 0x10c], eax 
00562d92  call dword ptr [edx + 0x3b4] 
00562d98  push eax 
00562d99  lea eax, [ebp - 0x5c] 
00562d9c  push eax 
00562d9d  call edi 
00562d9f  push eax 
00562da0  lea ecx, [ebp - 0x80] 
00562da3  push ecx 
00562da4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00562daa  add esp, 0x10 
00562dad  push eax 
00562dae  call dword ptr [0x5ea3d4] __vbaCastObjVar
00562db4  push eax 
00562db5  lea edx, [ebp - 0x60] 
00562db8  push edx 
00562db9  call edi 
00562dbb  lea ecx, [ebp - 0x64] 
00562dbe  push ecx 
00562dbf  lea edx, [ebp - 0x90] 
00562dc5  mov ebx, eax 
00562dc7  push edx 
00562dc8  mov dword ptr [ebp - 0x88], 8 
00562dd2  mov dword ptr [ebp - 0x90], 2 
00562ddc  mov eax, dword ptr [ebx] 
00562dde  push ebx 
00562ddf  call dword ptr [eax + 0x24] 
00562de2  test eax, eax 
00562de4  jge 0x562df5 
00562de6  push 0x24 
00562de8  push 0x40c928 
00562ded  push ebx 
00562dee  push eax 
00562def  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562df5  mov eax, dword ptr [ebp - 0x64] 
00562df8  mov ecx, dword ptr [eax] 
00562dfa  lea edx, [ebp - 0x68] 
00562dfd  push edx 
00562dfe  push eax 
00562dff  mov ebx, eax 
00562e01  call dword ptr [ecx + 0x34] 
00562e04  test eax, eax 
00562e06  jge 0x562e17 
00562e08  push 0x34 
00562e0a  push 0x40c970 
00562e0f  push ebx 
00562e10  push eax 
00562e11  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562e17  mov eax, dword ptr [ebp - 0x68] 
00562e1a  mov ecx, dword ptr [ebp - 0x10c] 
00562e20  push eax 
00562e21  lea edx, [ebp - 0x6c] 
00562e24  mov dword ptr [ebp - 0x68], 0 
00562e2b  mov ebx, dword ptr [ecx] 
00562e2d  push edx 
00562e2e  call edi 
00562e30  push eax 
00562e31  mov dword ptr [ebp - 0x4e4], ebx 
00562e37  mov ebx, dword ptr [ebp - 0x10c] 
00562e3d  mov eax, dword ptr [ebp - 0x4e4] 
00562e43  push ebx 
00562e44  call dword ptr [eax + 0x5c] 
00562e47  test eax, eax 
00562e49  jge 0x562e5a 
00562e4b  push 0x5c 
00562e4d  push 0x40c980 
00562e52  push ebx 
00562e53  push eax 
00562e54  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562e5a  lea ecx, [ebp - 0x70] 
00562e5d  push ecx 
00562e5e  lea edx, [ebp - 0x6c] 
00562e61  push edx 
00562e62  lea eax, [ebp - 0x64] 
00562e65  push eax 
00562e66  lea ecx, [ebp - 0x60] 
00562e69  push ecx 
00562e6a  lea edx, [ebp - 0x5c] 
00562e6d  push edx 
00562e6e  push 5 
00562e70  call dword ptr [0x5ea300] __vbaFreeObjList
00562e76  add esp, 0x18 
00562e79  lea eax, [ebp - 0x90] 
00562e7f  push eax 
00562e80  lea ecx, [ebp - 0x80] 
00562e83  push ecx 
00562e84  push 2 
00562e86  call dword ptr [0x5ea2f0] __vbaFreeVarList
00562e8c  mov edx, dword ptr [esi] 
00562e8e  add esp, 0xc 
00562e91  push esi 
00562e92  call dword ptr [edx + 0x330] 
00562e98  push eax 
00562e99  lea eax, [ebp - 0x70] 
00562e9c  push eax 
00562e9d  call edi 
00562e9f  mov ecx, dword ptr [esi] 
00562ea1  push 0x40c928 
00562ea6  push 0 
00562ea8  push 4 
00562eaa  push esi 
00562eab  mov dword ptr [ebp - 0x10c], eax 
00562eb1  call dword ptr [ecx + 0x3a8] 
00562eb7  push eax 
00562eb8  lea edx, [ebp - 0x5c] 
00562ebb  push edx 
00562ebc  call edi 
00562ebe  push eax 
00562ebf  lea eax, [ebp - 0x80] 
00562ec2  push eax 
00562ec3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00562ec9  add esp, 0x10 
00562ecc  push eax 
00562ecd  call dword ptr [0x5ea3d4] __vbaCastObjVar
00562ed3  push eax 
00562ed4  lea ecx, [ebp - 0x60] 
00562ed7  push ecx 
00562ed8  call edi 
00562eda  mov ebx, eax 
00562edc  lea eax, [ebp - 0x64] 
00562edf  push eax 
00562ee0  lea ecx, [ebp - 0x90] 
00562ee6  push ecx 
00562ee7  mov dword ptr [ebp - 0x88], 0xc 
00562ef1  mov dword ptr [ebp - 0x90], 2 
00562efb  mov edx, dword ptr [ebx] 
00562efd  push ebx 
00562efe  call dword ptr [edx + 0x24] 
00562f01  test eax, eax 
00562f03  jge 0x562f14 
00562f05  push 0x24 
00562f07  push 0x40c928 
00562f0c  push ebx 
00562f0d  push eax 
00562f0e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562f14  mov eax, dword ptr [ebp - 0x64] 
00562f17  mov edx, dword ptr [eax] 
00562f19  lea ecx, [ebp - 0x68] 
00562f1c  push ecx 
00562f1d  push eax 
00562f1e  mov ebx, eax 
00562f20  call dword ptr [edx + 0x34] 
00562f23  test eax, eax 
00562f25  jge 0x562f36 
00562f27  push 0x34 
00562f29  push 0x40c970 
00562f2e  push ebx 
00562f2f  push eax 
00562f30  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562f36  mov eax, dword ptr [ebp - 0x68] 
00562f39  mov edx, dword ptr [ebp - 0x10c] 
00562f3f  push eax 
00562f40  lea eax, [ebp - 0x6c] 
00562f43  mov dword ptr [ebp - 0x68], 0 
00562f4a  mov ebx, dword ptr [edx] 
00562f4c  push eax 
00562f4d  call edi 
00562f4f  mov dword ptr [ebp - 0x4e8], ebx 
00562f55  mov ebx, dword ptr [ebp - 0x10c] 
00562f5b  mov ecx, dword ptr [ebp - 0x4e8] 
00562f61  push eax 
00562f62  push ebx 
00562f63  call dword ptr [ecx + 0x5c] 
00562f66  test eax, eax 
00562f68  jge 0x562f79 
00562f6a  push 0x5c 
00562f6c  push 0x40c980 
00562f71  push ebx 
00562f72  push eax 
00562f73  call dword ptr [0x5ea324] __vbaHresultCheckObj
00562f79  lea edx, [ebp - 0x70] 
00562f7c  push edx 
00562f7d  lea eax, [ebp - 0x6c] 
00562f80  push eax 
00562f81  lea ecx, [ebp - 0x64] 
00562f84  push ecx 
00562f85  lea edx, [ebp - 0x60] 
00562f88  push edx 
00562f89  lea eax, [ebp - 0x5c] 
00562f8c  push eax 
00562f8d  push 5 
00562f8f  call dword ptr [0x5ea300] __vbaFreeObjList
00562f95  add esp, 0x18 
00562f98  lea ecx, [ebp - 0x90] 
00562f9e  push ecx 
00562f9f  lea edx, [ebp - 0x80] 
00562fa2  push edx 
00562fa3  push 2 
00562fa5  call dword ptr [0x5ea2f0] __vbaFreeVarList
00562fab  mov eax, dword ptr [esi] 
00562fad  add esp, 0xc 
00562fb0  push esi 
00562fb1  call dword ptr [eax + 0x300] 
00562fb7  push eax 
00562fb8  lea ecx, [ebp - 0x70] 
00562fbb  push ecx 
00562fbc  call edi 
00562fbe  mov edx, dword ptr [esi] 
00562fc0  push 0x40c928 
00562fc5  push 0 
00562fc7  push 4 
00562fc9  push esi 
00562fca  mov dword ptr [ebp - 0x10c], eax 
00562fd0  call dword ptr [edx + 0x3d8] 
00562fd6  push eax 
00562fd7  lea eax, [ebp - 0x5c] 
00562fda  push eax 
00562fdb  call edi 
00562fdd  push eax 
00562fde  lea ecx, [ebp - 0x80] 
00562fe1  push ecx 
00562fe2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00562fe8  add esp, 0x10 
00562feb  push eax 
00562fec  call dword ptr [0x5ea3d4] __vbaCastObjVar
00562ff2  push eax 
00562ff3  lea edx, [ebp - 0x60] 
00562ff6  push edx 
00562ff7  call edi 
00562ff9  lea ecx, [ebp - 0x64] 
00562ffc  push ecx 
00562ffd  lea edx, [ebp - 0x90] 
00563003  mov ebx, eax 
00563005  push edx 
00563006  mov dword ptr [ebp - 0x88], 1 
00563010  mov dword ptr [ebp - 0x90], 2 
0056301a  mov eax, dword ptr [ebx] 
0056301c  push ebx 
0056301d  call dword ptr [eax + 0x24] 
00563020  test eax, eax 
00563022  jge 0x563033 
00563024  push 0x24 
00563026  push 0x40c928 
0056302b  push ebx 
0056302c  push eax 
0056302d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563033  mov eax, dword ptr [ebp - 0x64] 
00563036  mov ecx, dword ptr [eax] 
00563038  lea edx, [ebp - 0x68] 
0056303b  push edx 
0056303c  push eax 
0056303d  mov ebx, eax 
0056303f  call dword ptr [ecx + 0x34] 
00563042  test eax, eax 
00563044  jge 0x563055 
00563046  push 0x34 
00563048  push 0x40c970 
0056304d  push ebx 
0056304e  push eax 
0056304f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563055  mov eax, dword ptr [ebp - 0x68] 
00563058  mov ecx, dword ptr [ebp - 0x10c] 
0056305e  push eax 
0056305f  lea edx, [ebp - 0x6c] 
00563062  mov dword ptr [ebp - 0x68], 0 
00563069  mov ebx, dword ptr [ecx] 
0056306b  push edx 
0056306c  call edi 
0056306e  push eax 
0056306f  mov dword ptr [ebp - 0x4ec], ebx 
00563075  mov ebx, dword ptr [ebp - 0x10c] 
0056307b  mov eax, dword ptr [ebp - 0x4ec] 
00563081  push ebx 
00563082  call dword ptr [eax + 0x64] 
00563085  test eax, eax 
00563087  jge 0x563098 
00563089  push 0x64 
0056308b  push 0x40d8e0 
00563090  push ebx 
00563091  push eax 
00563092  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563098  lea ecx, [ebp - 0x70] 
0056309b  push ecx 
0056309c  lea edx, [ebp - 0x6c] 
0056309f  push edx 
005630a0  lea eax, [ebp - 0x64] 
005630a3  push eax 
005630a4  lea ecx, [ebp - 0x60] 
005630a7  push ecx 
005630a8  lea edx, [ebp - 0x5c] 
005630ab  push edx 
005630ac  push 5 
005630ae  call dword ptr [0x5ea300] __vbaFreeObjList
005630b4  add esp, 0x18 
005630b7  lea eax, [ebp - 0x90] 
005630bd  push eax 
005630be  lea ecx, [ebp - 0x80] 
005630c1  push ecx 
005630c2  push 2 
005630c4  call dword ptr [0x5ea2f0] __vbaFreeVarList
005630ca  mov edx, dword ptr [esi] 
005630cc  add esp, 0xc 
005630cf  push esi 
005630d0  call dword ptr [edx + 0x394] 
005630d6  push eax 
005630d7  lea eax, [ebp - 0x70] 
005630da  push eax 
005630db  call edi 
005630dd  mov ecx, dword ptr [esi] 
005630df  push 0x40c928 
005630e4  push 0 
005630e6  push 4 
005630e8  push esi 
005630e9  mov dword ptr [ebp - 0x10c], eax 
005630ef  call dword ptr [ecx + 0x3d0] 
005630f5  push eax 
005630f6  lea edx, [ebp - 0x5c] 
005630f9  push edx 
005630fa  call edi 
005630fc  push eax 
005630fd  lea eax, [ebp - 0x80] 
00563100  push eax 
00563101  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00563107  add esp, 0x10 
0056310a  push eax 
0056310b  call dword ptr [0x5ea3d4] __vbaCastObjVar
00563111  push eax 
00563112  lea ecx, [ebp - 0x60] 
00563115  push ecx 
00563116  call edi 
00563118  mov ebx, eax 
0056311a  lea eax, [ebp - 0x64] 
0056311d  push eax 
0056311e  lea ecx, [ebp - 0x90] 
00563124  push ecx 
00563125  mov dword ptr [ebp - 0x88], 1 
0056312f  mov dword ptr [ebp - 0x90], 2 
00563139  mov edx, dword ptr [ebx] 
0056313b  push ebx 
0056313c  call dword ptr [edx + 0x24] 
0056313f  test eax, eax 
00563141  jge 0x563152 
00563143  push 0x24 
00563145  push 0x40c928 
0056314a  push ebx 
0056314b  push eax 
0056314c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563152  mov eax, dword ptr [ebp - 0x64] 
00563155  mov edx, dword ptr [eax] 
00563157  lea ecx, [ebp - 0x68] 
0056315a  push ecx 
0056315b  push eax 
0056315c  mov ebx, eax 
0056315e  call dword ptr [edx + 0x34] 
00563161  test eax, eax 
00563163  jge 0x563174 
00563165  push 0x34 
00563167  push 0x40c970 
0056316c  push ebx 
0056316d  push eax 
0056316e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563174  mov eax, dword ptr [ebp - 0x68] 
00563177  mov edx, dword ptr [ebp - 0x10c] 
0056317d  push eax 
0056317e  lea eax, [ebp - 0x6c] 
00563181  mov dword ptr [ebp - 0x68], 0 
00563188  mov ebx, dword ptr [edx] 
0056318a  push eax 
0056318b  call edi 
0056318d  mov dword ptr [ebp - 0x4f0], ebx 
00563193  mov ebx, dword ptr [ebp - 0x10c] 
00563199  mov ecx, dword ptr [ebp - 0x4f0] 
0056319f  push eax 
005631a0  push ebx 
005631a1  call dword ptr [ecx + 0x5c] 
005631a4  test eax, eax 
005631a6  jge 0x5631b7 
005631a8  push 0x5c 
005631aa  push 0x40c980 
005631af  push ebx 
005631b0  push eax 
005631b1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005631b7  lea edx, [ebp - 0x70] 
005631ba  push edx 
005631bb  lea eax, [ebp - 0x6c] 
005631be  push eax 
005631bf  lea ecx, [ebp - 0x64] 
005631c2  push ecx 
005631c3  lea edx, [ebp - 0x60] 
005631c6  push edx 
005631c7  lea eax, [ebp - 0x5c] 
005631ca  push eax 
005631cb  push 5 
005631cd  call dword ptr [0x5ea300] __vbaFreeObjList
005631d3  add esp, 0x18 
005631d6  lea ecx, [ebp - 0x90] 
005631dc  push ecx 
005631dd  lea edx, [ebp - 0x80] 
005631e0  push edx 
005631e1  push 2 
005631e3  call dword ptr [0x5ea2f0] __vbaFreeVarList
005631e9  mov eax, dword ptr [esi] 
005631eb  add esp, 0xc 
005631ee  push esi 
005631ef  call dword ptr [eax + 0x398] 
005631f5  push eax 
005631f6  lea ecx, [ebp - 0x70] 
005631f9  push ecx 
005631fa  call edi 
005631fc  mov edx, dword ptr [esi] 
005631fe  push 0x40c928 
00563203  push 0 
00563205  push 4 
00563207  push esi 
00563208  mov dword ptr [ebp - 0x10c], eax 
0056320e  call dword ptr [edx + 0x3d4] 
00563214  push eax 
00563215  lea eax, [ebp - 0x5c] 
00563218  push eax 
00563219  call edi 
0056321b  push eax 
0056321c  lea ecx, [ebp - 0x80] 
0056321f  push ecx 
00563220  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00563226  add esp, 0x10 
00563229  push eax 
0056322a  call dword ptr [0x5ea3d4] __vbaCastObjVar
00563230  push eax 
00563231  lea edx, [ebp - 0x60] 
00563234  push edx 
00563235  call edi 
00563237  lea ecx, [ebp - 0x64] 
0056323a  push ecx 
0056323b  lea edx, [ebp - 0x90] 
00563241  mov ebx, eax 
00563243  push edx 
00563244  mov dword ptr [ebp - 0x88], 1 
0056324e  mov dword ptr [ebp - 0x90], 2 
00563258  mov eax, dword ptr [ebx] 
0056325a  push ebx 
0056325b  call dword ptr [eax + 0x24] 
0056325e  test eax, eax 
00563260  jge 0x563271 
00563262  push 0x24 
00563264  push 0x40c928 
00563269  push ebx 
0056326a  push eax 
0056326b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563271  mov eax, dword ptr [ebp - 0x64] 
00563274  mov ecx, dword ptr [eax] 
00563276  lea edx, [ebp - 0x68] 
00563279  push edx 
0056327a  push eax 
0056327b  mov ebx, eax 
0056327d  call dword ptr [ecx + 0x34] 
00563280  test eax, eax 
00563282  jge 0x563293 
00563284  push 0x34 
00563286  push 0x40c970 
0056328b  push ebx 
0056328c  push eax 
0056328d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563293  mov eax, dword ptr [ebp - 0x68] 
00563296  mov ecx, dword ptr [ebp - 0x10c] 
0056329c  push eax 
0056329d  lea edx, [ebp - 0x6c] 
005632a0  mov dword ptr [ebp - 0x68], 0 
005632a7  mov ebx, dword ptr [ecx] 
005632a9  push edx 
005632aa  call edi 
005632ac  push eax 
005632ad  mov dword ptr [ebp - 0x4f4], ebx 
005632b3  mov ebx, dword ptr [ebp - 0x10c] 
005632b9  mov eax, dword ptr [ebp - 0x4f4] 
005632bf  push ebx 
005632c0  call dword ptr [eax + 0x5c] 
005632c3  test eax, eax 
005632c5  jge 0x5632d6 
005632c7  push 0x5c 
005632c9  push 0x40c980 
005632ce  push ebx 
005632cf  push eax 
005632d0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005632d6  lea ecx, [ebp - 0x70] 
005632d9  push ecx 
005632da  lea edx, [ebp - 0x6c] 
005632dd  push edx 
005632de  lea eax, [ebp - 0x64] 
005632e1  push eax 
005632e2  lea ecx, [ebp - 0x60] 
005632e5  push ecx 
005632e6  lea edx, [ebp - 0x5c] 
005632e9  push edx 
005632ea  push 5 
005632ec  call dword ptr [0x5ea300] __vbaFreeObjList
005632f2  add esp, 0x18 
005632f5  lea eax, [ebp - 0x90] 
005632fb  push eax 
005632fc  lea ecx, [ebp - 0x80] 
005632ff  push ecx 
00563300  push 2 
00563302  call dword ptr [0x5ea2f0] __vbaFreeVarList
00563308  mov edx, dword ptr [esi] 
0056330a  add esp, 0xc 
0056330d  push esi 
0056330e  call dword ptr [edx + 0x390] 
00563314  push eax 
00563315  lea eax, [ebp - 0x70] 
00563318  push eax 
00563319  call edi 
0056331b  mov ecx, dword ptr [esi] 
0056331d  push 0x40c928 
00563322  push 0 
00563324  push 4 
00563326  push esi 
00563327  mov dword ptr [ebp - 0x10c], eax 
0056332d  call dword ptr [ecx + 0x3cc] 
00563333  push eax 
00563334  lea edx, [ebp - 0x5c] 
00563337  push edx 
00563338  call edi 
0056333a  push eax 
0056333b  lea eax, [ebp - 0x80] 
0056333e  push eax 
0056333f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00563345  add esp, 0x10 
00563348  push eax 
00563349  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056334f  push eax 
00563350  lea ecx, [ebp - 0x60] 
00563353  push ecx 
00563354  call edi 
00563356  mov ebx, eax 
00563358  lea eax, [ebp - 0x64] 
0056335b  push eax 
0056335c  lea ecx, [ebp - 0x90] 
00563362  push ecx 
00563363  mov dword ptr [ebp - 0x88], 0xc 
0056336d  mov dword ptr [ebp - 0x90], 2 
00563377  mov edx, dword ptr [ebx] 
00563379  push ebx 
0056337a  call dword ptr [edx + 0x24] 
0056337d  test eax, eax 
0056337f  jge 0x563390 
00563381  push 0x24 
00563383  push 0x40c928 
00563388  push ebx 
00563389  push eax 
0056338a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563390  mov eax, dword ptr [ebp - 0x64] 
00563393  mov edx, dword ptr [eax] 
00563395  lea ecx, [ebp - 0x68] 
00563398  push ecx 
00563399  push eax 
0056339a  mov ebx, eax 
0056339c  call dword ptr [edx + 0x34] 
0056339f  test eax, eax 
005633a1  jge 0x5633b2 
005633a3  push 0x34 
005633a5  push 0x40c970 
005633aa  push ebx 
005633ab  push eax 
005633ac  call dword ptr [0x5ea324] __vbaHresultCheckObj
005633b2  mov eax, dword ptr [ebp - 0x68] 
005633b5  mov edx, dword ptr [ebp - 0x10c] 
005633bb  push eax 
005633bc  lea eax, [ebp - 0x6c] 
005633bf  mov dword ptr [ebp - 0x68], 0 
005633c6  mov ebx, dword ptr [edx] 
005633c8  push eax 
005633c9  call edi 
005633cb  mov dword ptr [ebp - 0x4f8], ebx 
005633d1  mov ebx, dword ptr [ebp - 0x10c] 
005633d7  mov ecx, dword ptr [ebp - 0x4f8] 
005633dd  push eax 
005633de  push ebx 
005633df  call dword ptr [ecx + 0x5c] 
005633e2  test eax, eax 
005633e4  jge 0x5633f5 
005633e6  push 0x5c 
005633e8  push 0x40c980 
005633ed  push ebx 
005633ee  push eax 
005633ef  call dword ptr [0x5ea324] __vbaHresultCheckObj
005633f5  lea edx, [ebp - 0x70] 
005633f8  push edx 
005633f9  lea eax, [ebp - 0x6c] 
005633fc  push eax 
005633fd  lea ecx, [ebp - 0x64] 
00563400  push ecx 
00563401  lea edx, [ebp - 0x60] 
00563404  push edx 
00563405  lea eax, [ebp - 0x5c] 
00563408  push eax 
00563409  push 5 
0056340b  call dword ptr [0x5ea300] __vbaFreeObjList
00563411  add esp, 0x18 
00563414  lea ecx, [ebp - 0x90] 
0056341a  push ecx 
0056341b  lea edx, [ebp - 0x80] 
0056341e  push edx 
0056341f  push 2 
00563421  call dword ptr [0x5ea2f0] __vbaFreeVarList
00563427  mov eax, dword ptr [esi] 
00563429  add esp, 0xc 
0056342c  push esi 
0056342d  call dword ptr [eax + 0x384] 
00563433  push eax 
00563434  lea ecx, [ebp - 0x70] 
00563437  push ecx 
00563438  call edi 
0056343a  mov edx, dword ptr [esi] 
0056343c  push 0x40c928 
00563441  push 0 
00563443  push 4 
00563445  push esi 
00563446  mov dword ptr [ebp - 0x10c], eax 
0056344c  call dword ptr [edx + 0x3cc] 
00563452  push eax 
00563453  lea eax, [ebp - 0x5c] 
00563456  push eax 
00563457  call edi 
00563459  push eax 
0056345a  lea ecx, [ebp - 0x80] 
0056345d  push ecx 
0056345e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00563464  add esp, 0x10 
00563467  push eax 
00563468  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056346e  push eax 
0056346f  lea edx, [ebp - 0x60] 
00563472  push edx 
00563473  call edi 
00563475  lea ecx, [ebp - 0x64] 
00563478  push ecx 
00563479  lea edx, [ebp - 0x90] 
0056347f  mov ebx, eax 
00563481  push edx 
00563482  mov dword ptr [ebp - 0x88], 0xa 
0056348c  mov dword ptr [ebp - 0x90], 2 
00563496  mov eax, dword ptr [ebx] 
00563498  push ebx 
00563499  call dword ptr [eax + 0x24] 
0056349c  test eax, eax 
0056349e  jge 0x5634af 
005634a0  push 0x24 
005634a2  push 0x40c928 
005634a7  push ebx 
005634a8  push eax 
005634a9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005634af  mov eax, dword ptr [ebp - 0x64] 
005634b2  mov ecx, dword ptr [eax] 
005634b4  lea edx, [ebp - 0x68] 
005634b7  push edx 
005634b8  push eax 
005634b9  mov ebx, eax 
005634bb  call dword ptr [ecx + 0x34] 
005634be  test eax, eax 
005634c0  jge 0x5634d1 
005634c2  push 0x34 
005634c4  push 0x40c970 
005634c9  push ebx 
005634ca  push eax 
005634cb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005634d1  mov eax, dword ptr [ebp - 0x68] 
005634d4  mov ecx, dword ptr [ebp - 0x10c] 
005634da  push eax 
005634db  lea edx, [ebp - 0x6c] 
005634de  mov dword ptr [ebp - 0x68], 0 
005634e5  mov ebx, dword ptr [ecx] 
005634e7  push edx 
005634e8  call edi 
005634ea  push eax 
005634eb  mov dword ptr [ebp - 0x4fc], ebx 
005634f1  mov ebx, dword ptr [ebp - 0x10c] 
005634f7  mov eax, dword ptr [ebp - 0x4fc] 
005634fd  push ebx 
005634fe  call dword ptr [eax + 0x5c] 
00563501  test eax, eax 
00563503  jge 0x563514 
00563505  push 0x5c 
00563507  push 0x40c980 
0056350c  push ebx 
0056350d  push eax 
0056350e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563514  lea ecx, [ebp - 0x70] 
00563517  push ecx 
00563518  lea edx, [ebp - 0x6c] 
0056351b  push edx 
0056351c  lea eax, [ebp - 0x64] 
0056351f  push eax 
00563520  lea ecx, [ebp - 0x60] 
00563523  push ecx 
00563524  lea edx, [ebp - 0x5c] 
00563527  push edx 
00563528  push 5 
0056352a  call dword ptr [0x5ea300] __vbaFreeObjList
00563530  add esp, 0x18 
00563533  lea eax, [ebp - 0x90] 
00563539  push eax 
0056353a  lea ecx, [ebp - 0x80] 
0056353d  push ecx 
0056353e  push 2 
00563540  call dword ptr [0x5ea2f0] __vbaFreeVarList
00563546  mov edx, dword ptr [esi] 
00563548  add esp, 0xc 
0056354b  push esi 
0056354c  call dword ptr [edx + 0x388] 
00563552  push eax 
00563553  lea eax, [ebp - 0x70] 
00563556  push eax 
00563557  call edi 
00563559  mov ecx, dword ptr [esi] 
0056355b  push 0x40c928 
00563560  push 0 
00563562  push 4 
00563564  push esi 
00563565  mov dword ptr [ebp - 0x10c], eax 
0056356b  call dword ptr [ecx + 0x3d0] 
00563571  push eax 
00563572  lea edx, [ebp - 0x5c] 
00563575  push edx 
00563576  call edi 
00563578  push eax 
00563579  lea eax, [ebp - 0x80] 
0056357c  push eax 
0056357d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00563583  add esp, 0x10 
00563586  push eax 
00563587  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056358d  push eax 
0056358e  lea ecx, [ebp - 0x60] 
00563591  push ecx 
00563592  call edi 
00563594  mov ebx, eax 
00563596  lea eax, [ebp - 0x64] 
00563599  push eax 
0056359a  lea ecx, [ebp - 0x90] 
005635a0  push ecx 
005635a1  mov dword ptr [ebp - 0x88], 4 
005635ab  mov dword ptr [ebp - 0x90], 2 
005635b5  mov edx, dword ptr [ebx] 
005635b7  push ebx 
005635b8  call dword ptr [edx + 0x24] 
005635bb  test eax, eax 
005635bd  jge 0x5635ce 
005635bf  push 0x24 
005635c1  push 0x40c928 
005635c6  push ebx 
005635c7  push eax 
005635c8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005635ce  mov eax, dword ptr [ebp - 0x64] 
005635d1  mov edx, dword ptr [eax] 
005635d3  lea ecx, [ebp - 0x68] 
005635d6  push ecx 
005635d7  push eax 
005635d8  mov ebx, eax 
005635da  call dword ptr [edx + 0x34] 
005635dd  test eax, eax 
005635df  jge 0x5635f0 
005635e1  push 0x34 
005635e3  push 0x40c970 
005635e8  push ebx 
005635e9  push eax 
005635ea  call dword ptr [0x5ea324] __vbaHresultCheckObj
005635f0  mov eax, dword ptr [ebp - 0x68] 
005635f3  mov edx, dword ptr [ebp - 0x10c] 
005635f9  push eax 
005635fa  lea eax, [ebp - 0x6c] 
005635fd  mov dword ptr [ebp - 0x68], 0 
00563604  mov ebx, dword ptr [edx] 
00563606  push eax 
00563607  call edi 
00563609  mov dword ptr [ebp - 0x500], ebx 
0056360f  mov ebx, dword ptr [ebp - 0x10c] 
00563615  mov ecx, dword ptr [ebp - 0x500] 
0056361b  push eax 
0056361c  push ebx 
0056361d  call dword ptr [ecx + 0x5c] 
00563620  test eax, eax 
00563622  jge 0x563633 
00563624  push 0x5c 
00563626  push 0x40c980 
0056362b  push ebx 
0056362c  push eax 
0056362d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563633  lea edx, [ebp - 0x70] 
00563636  push edx 
00563637  lea eax, [ebp - 0x6c] 
0056363a  push eax 
0056363b  lea ecx, [ebp - 0x64] 
0056363e  push ecx 
0056363f  lea edx, [ebp - 0x60] 
00563642  push edx 
00563643  lea eax, [ebp - 0x5c] 
00563646  push eax 
00563647  push 5 
00563649  call dword ptr [0x5ea300] __vbaFreeObjList
0056364f  add esp, 0x18 
00563652  lea ecx, [ebp - 0x90] 
00563658  push ecx 
00563659  lea edx, [ebp - 0x80] 
0056365c  push edx 
0056365d  push 2 
0056365f  call dword ptr [0x5ea2f0] __vbaFreeVarList
00563665  mov eax, dword ptr [esi] 
00563667  add esp, 0xc 
0056366a  push esi 
0056366b  call dword ptr [eax + 0x38c] 
00563671  push eax 
00563672  lea ecx, [ebp - 0x70] 
00563675  push ecx 
00563676  call edi 
00563678  mov edx, dword ptr [esi] 
0056367a  push 0x40c928 
0056367f  push 0 
00563681  push 4 
00563683  push esi 
00563684  mov dword ptr [ebp - 0x10c], eax 
0056368a  call dword ptr [edx + 0x3d4] 
00563690  push eax 
00563691  lea eax, [ebp - 0x5c] 
00563694  push eax 
00563695  call edi 
00563697  push eax 
00563698  lea ecx, [ebp - 0x80] 
0056369b  push ecx 
0056369c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005636a2  add esp, 0x10 
005636a5  push eax 
005636a6  call dword ptr [0x5ea3d4] __vbaCastObjVar
005636ac  push eax 
005636ad  lea edx, [ebp - 0x60] 
005636b0  push edx 
005636b1  call edi 
005636b3  lea ecx, [ebp - 0x64] 
005636b6  push ecx 
005636b7  lea edx, [ebp - 0x90] 
005636bd  mov ebx, eax 
005636bf  push edx 
005636c0  mov dword ptr [ebp - 0x88], 6 
005636ca  mov dword ptr [ebp - 0x90], 2 
005636d4  mov eax, dword ptr [ebx] 
005636d6  push ebx 
005636d7  call dword ptr [eax + 0x24] 
005636da  test eax, eax 
005636dc  jge 0x5636ed 
005636de  push 0x24 
005636e0  push 0x40c928 
005636e5  push ebx 
005636e6  push eax 
005636e7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005636ed  mov eax, dword ptr [ebp - 0x64] 
005636f0  mov ecx, dword ptr [eax] 
005636f2  lea edx, [ebp - 0x68] 
005636f5  push edx 
005636f6  push eax 
005636f7  mov ebx, eax 
005636f9  call dword ptr [ecx + 0x34] 
005636fc  test eax, eax 
005636fe  jge 0x56370f 
00563700  push 0x34 
00563702  push 0x40c970 
00563707  push ebx 
00563708  push eax 
00563709  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056370f  mov eax, dword ptr [ebp - 0x68] 
00563712  mov ecx, dword ptr [ebp - 0x10c] 
00563718  push eax 
00563719  lea edx, [ebp - 0x6c] 
0056371c  mov dword ptr [ebp - 0x68], 0 
00563723  mov ebx, dword ptr [ecx] 
00563725  push edx 
00563726  call edi 
00563728  push eax 
00563729  mov dword ptr [ebp - 0x504], ebx 
0056372f  mov ebx, dword ptr [ebp - 0x10c] 
00563735  mov eax, dword ptr [ebp - 0x504] 
0056373b  push ebx 
0056373c  call dword ptr [eax + 0x5c] 
0056373f  test eax, eax 
00563741  jge 0x563752 
00563743  push 0x5c 
00563745  push 0x40c980 
0056374a  push ebx 
0056374b  push eax 
0056374c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563752  lea ecx, [ebp - 0x70] 
00563755  push ecx 
00563756  lea edx, [ebp - 0x6c] 
00563759  push edx 
0056375a  lea eax, [ebp - 0x64] 
0056375d  push eax 
0056375e  lea ecx, [ebp - 0x60] 
00563761  push ecx 
00563762  lea edx, [ebp - 0x5c] 
00563765  push edx 
00563766  push 5 
00563768  call dword ptr [0x5ea300] __vbaFreeObjList
0056376e  add esp, 0x18 
00563771  lea eax, [ebp - 0x90] 
00563777  push eax 
00563778  lea ecx, [ebp - 0x80] 
0056377b  push ecx 
0056377c  push 2 
0056377e  call dword ptr [0x5ea2f0] __vbaFreeVarList
00563784  mov edx, dword ptr [esi] 
00563786  add esp, 0xc 
00563789  push esi 
0056378a  call dword ptr [edx + 0x36c] 
00563790  push eax 
00563791  lea eax, [ebp - 0x70] 
00563794  push eax 
00563795  call edi 
00563797  mov ecx, dword ptr [esi] 
00563799  push 0x40c928 
0056379e  push 0 
005637a0  push 4 
005637a2  push esi 
005637a3  mov dword ptr [ebp - 0x10c], eax 
005637a9  call dword ptr [ecx + 0x3d8] 
005637af  push eax 
005637b0  lea edx, [ebp - 0x5c] 
005637b3  push edx 
005637b4  call edi 
005637b6  push eax 
005637b7  lea eax, [ebp - 0x80] 
005637ba  push eax 
005637bb  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005637c1  add esp, 0x10 
005637c4  push eax 
005637c5  call dword ptr [0x5ea3d4] __vbaCastObjVar
005637cb  push eax 
005637cc  lea ecx, [ebp - 0x60] 
005637cf  push ecx 
005637d0  call edi 
005637d2  mov ebx, eax 
005637d4  lea eax, [ebp - 0x64] 
005637d7  push eax 
005637d8  lea ecx, [ebp - 0x90] 
005637de  push ecx 
005637df  mov dword ptr [ebp - 0x88], 1 
005637e9  mov dword ptr [ebp - 0x90], 2 
005637f3  mov edx, dword ptr [ebx] 
005637f5  push ebx 
005637f6  call dword ptr [edx + 0x24] 
005637f9  test eax, eax 
005637fb  jge 0x56380c 
005637fd  push 0x24 
005637ff  push 0x40c928 
00563804  push ebx 
00563805  push eax 
00563806  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056380c  mov eax, dword ptr [ebp - 0x64] 
0056380f  mov edx, dword ptr [eax] 
00563811  lea ecx, [ebp - 0x68] 
00563814  push ecx 
00563815  push eax 
00563816  mov ebx, eax 
00563818  call dword ptr [edx + 0x34] 
0056381b  test eax, eax 
0056381d  jge 0x56382e 
0056381f  push 0x34 
00563821  push 0x40c970 
00563826  push ebx 
00563827  push eax 
00563828  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056382e  mov eax, dword ptr [ebp - 0x68] 
00563831  mov edx, dword ptr [ebp - 0x10c] 
00563837  push eax 
00563838  lea eax, [ebp - 0x6c] 
0056383b  mov dword ptr [ebp - 0x68], 0 
00563842  mov ebx, dword ptr [edx] 
00563844  push eax 
00563845  call edi 
00563847  mov dword ptr [ebp - 0x508], ebx 
0056384d  mov ebx, dword ptr [ebp - 0x10c] 
00563853  mov ecx, dword ptr [ebp - 0x508] 
00563859  push eax 
0056385a  push ebx 
0056385b  call dword ptr [ecx + 0x64] 
0056385e  test eax, eax 
00563860  jge 0x563871 
00563862  push 0x64 
00563864  push 0x40d8e0 
00563869  push ebx 
0056386a  push eax 
0056386b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563871  lea edx, [ebp - 0x70] 
00563874  push edx 
00563875  lea eax, [ebp - 0x6c] 
00563878  push eax 
00563879  lea ecx, [ebp - 0x64] 
0056387c  push ecx 
0056387d  lea edx, [ebp - 0x60] 
00563880  push edx 
00563881  lea eax, [ebp - 0x5c] 
00563884  push eax 
00563885  push 5 
00563887  call dword ptr [0x5ea300] __vbaFreeObjList
0056388d  add esp, 0x18 
00563890  lea ecx, [ebp - 0x90] 
00563896  push ecx 
00563897  lea edx, [ebp - 0x80] 
0056389a  push edx 
0056389b  push 2 
0056389d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005638a3  add esp, 0xc 
005638a6  cmp word ptr [0x5e0088], 0x320 
005638af  jne 0x563db9 
005638b5  mov eax, dword ptr [esi] 
005638b7  push esi 
005638b8  call dword ptr [eax + 0x308] 
005638be  push eax 
005638bf  lea ecx, [ebp - 0x5c] 
005638c2  push ecx 
005638c3  call edi 
005638c5  mov ebx, eax 
005638c7  mov edx, dword ptr [ebx] 
005638c9  lea eax, [ebp - 0x60] 
005638cc  push eax 
005638cd  push 3 
005638cf  push ebx 
005638d0  call dword ptr [edx + 0x40] 
005638d3  test eax, eax 
005638d5  jge 0x5638e6 
005638d7  push 0x40 
005638d9  push 0x40dadc 
005638de  push ebx 
005638df  push eax 
005638e0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005638e6  sub esp, 0x10 
005638e9  mov ebx, esp 
005638eb  mov eax, dword ptr [ebp - 0x60] 
005638ee  mov ecx, 2 
005638f3  mov dword ptr [ebx], ecx 
005638f5  mov dword ptr [ebp - 0xd0], ecx 
005638fb  mov ecx, dword ptr [ebp - 0xec] 
00563901  mov dword ptr [ebx + 4], ecx 
00563904  mov ecx, 0x10 
00563909  mov dword ptr [ebx + 8], ecx 
0056390c  mov ecx, dword ptr [ebp - 0xe4] 
00563912  mov dword ptr [ebx + 0xc], ecx 
00563915  sub esp, 0x10 
00563918  mov ebx, esp 
0056391a  mov ecx, 2 
0056391f  mov dword ptr [ebx], ecx 
00563921  mov ecx, dword ptr [ebp - 0xdc] 
00563927  mov dword ptr [ebx + 4], ecx 
0056392a  mov ecx, 0x11 
0056392f  mov dword ptr [ebx + 8], ecx 
00563932  mov ecx, dword ptr [ebp - 0xd4] 
00563938  mov dword ptr [ebx + 0xc], ecx 
0056393b  mov ebx, dword ptr [ebp - 0xd0] 
00563941  sub esp, 0x10 
00563944  mov ecx, esp 
00563946  mov dword ptr [ecx], ebx 
00563948  mov ebx, dword ptr [ebp - 0xcc] 
0056394e  mov dword ptr [ecx + 4], ebx 
00563951  mov dword ptr [ebp - 0xc8], 0 
0056395b  mov ebx, dword ptr [ebp - 0xc8] 
00563961  mov edx, dword ptr [eax] 
00563963  mov dword ptr [ecx + 8], ebx 
00563966  mov ebx, dword ptr [ebp - 0xc4] 
0056396c  push 0x42f00000 
00563971  push eax 
00563972  mov dword ptr [ebp - 0x104], eax 
00563978  mov dword ptr [ecx + 0xc], ebx 
0056397b  call dword ptr [edx + 0x268] 
00563981  test eax, eax 
00563983  jge 0x56399d 
00563985  mov edx, dword ptr [ebp - 0x104] 
0056398b  push 0x268 
00563990  push 0x40d8e0 
00563995  push edx 
00563996  push eax 
00563997  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056399d  lea eax, [ebp - 0x60] 
005639a0  push eax 
005639a1  lea ecx, [ebp - 0x5c] 
005639a4  push ecx 
005639a5  push 2 
005639a7  call dword ptr [0x5ea300] __vbaFreeObjList
005639ad  mov edx, dword ptr [esi] 
005639af  add esp, 0xc 
005639b2  push esi 
005639b3  call dword ptr [edx + 0x308] 
005639b9  push eax 
005639ba  lea eax, [ebp - 0x5c] 
005639bd  push eax 
005639be  call edi 
005639c0  lea edx, [ebp - 0x60] 
005639c3  push edx 
005639c4  mov ebx, eax 
005639c6  mov ecx, dword ptr [ebx] 
005639c8  push 4 
005639ca  push ebx 
005639cb  call dword ptr [ecx + 0x40] 
005639ce  test eax, eax 
005639d0  jge 0x5639e1 
005639d2  push 0x40 
005639d4  push 0x40dadc 
005639d9  push ebx 
005639da  push eax 
005639db  call dword ptr [0x5ea324] __vbaHresultCheckObj
005639e1  sub esp, 0x10 
005639e4  mov ebx, esp 
005639e6  mov eax, dword ptr [ebp - 0x60] 
005639e9  mov ecx, 2 
005639ee  mov dword ptr [ebx], ecx 
005639f0  mov dword ptr [ebp - 0xd0], ecx 
005639f6  mov ecx, dword ptr [ebp - 0xec] 
005639fc  mov dword ptr [ebx + 4], ecx 
005639ff  mov ecx, 0x10 
00563a04  mov dword ptr [ebx + 8], ecx 
00563a07  mov ecx, dword ptr [ebp - 0xe4] 
00563a0d  mov dword ptr [ebx + 0xc], ecx 
00563a10  sub esp, 0x10 
00563a13  mov ebx, esp 
00563a15  mov ecx, 2 
00563a1a  mov dword ptr [ebx], ecx 
00563a1c  mov ecx, dword ptr [ebp - 0xdc] 
00563a22  mov dword ptr [ebx + 4], ecx 
00563a25  mov ecx, 0x11 
00563a2a  mov dword ptr [ebx + 8], ecx 
00563a2d  mov ecx, dword ptr [ebp - 0xd4] 
00563a33  mov dword ptr [ebx + 0xc], ecx 
00563a36  mov ebx, dword ptr [ebp - 0xd0] 
00563a3c  sub esp, 0x10 
00563a3f  mov ecx, esp 
00563a41  mov dword ptr [ecx], ebx 
00563a43  mov ebx, dword ptr [ebp - 0xcc] 
00563a49  mov dword ptr [ecx + 4], ebx 
00563a4c  mov dword ptr [ebp - 0xc8], 0xe 
00563a56  mov ebx, dword ptr [ebp - 0xc8] 
00563a5c  mov edx, dword ptr [eax] 
00563a5e  mov dword ptr [ecx + 8], ebx 
00563a61  mov ebx, dword ptr [ebp - 0xc4] 
00563a67  push 0x42da0000 
00563a6c  push eax 
00563a6d  mov dword ptr [ebp - 0x104], eax 
00563a73  mov dword ptr [ecx + 0xc], ebx 
00563a76  call dword ptr [edx + 0x268] 
00563a7c  test eax, eax 
00563a7e  jge 0x563a98 
00563a80  mov edx, dword ptr [ebp - 0x104] 
00563a86  push 0x268 
00563a8b  push 0x40d8e0 
00563a90  push edx 
00563a91  push eax 
00563a92  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563a98  lea eax, [ebp - 0x60] 
00563a9b  push eax 
00563a9c  lea ecx, [ebp - 0x5c] 
00563a9f  push ecx 
00563aa0  push 2 
00563aa2  call dword ptr [0x5ea300] __vbaFreeObjList
00563aa8  mov edx, dword ptr [esi] 
00563aaa  add esp, 0xc 
00563aad  push esi 
00563aae  call dword ptr [edx + 0x308] 
00563ab4  push eax 
00563ab5  lea eax, [ebp - 0x5c] 
00563ab8  push eax 
00563ab9  call edi 
00563abb  lea edx, [ebp - 0x60] 
00563abe  push edx 
00563abf  mov ebx, eax 
00563ac1  mov ecx, dword ptr [ebx] 
00563ac3  push 1 
00563ac5  push ebx 
00563ac6  call dword ptr [ecx + 0x40] 
00563ac9  test eax, eax 
00563acb  jge 0x563adc 
00563acd  push 0x40 
00563acf  push 0x40dadc 
00563ad4  push ebx 
00563ad5  push eax 
00563ad6  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563adc  sub esp, 0x10 
00563adf  mov ebx, esp 
00563ae1  mov eax, dword ptr [ebp - 0x60] 
00563ae4  mov ecx, 2 
00563ae9  mov dword ptr [ebx], ecx 
00563aeb  mov dword ptr [ebp - 0xd0], ecx 
00563af1  mov ecx, dword ptr [ebp - 0xec] 
00563af7  mov dword ptr [ebx + 4], ecx 
00563afa  mov ecx, 0x10 
00563aff  mov dword ptr [ebx + 8], ecx 
00563b02  mov ecx, dword ptr [ebp - 0xe4] 
00563b08  mov dword ptr [ebx + 0xc], ecx 
00563b0b  sub esp, 0x10 
00563b0e  mov ebx, esp 
00563b10  mov ecx, 2 
00563b15  mov dword ptr [ebx], ecx 
00563b17  mov ecx, dword ptr [ebp - 0xdc] 
00563b1d  mov dword ptr [ebx + 4], ecx 
00563b20  mov ecx, 0x11 
00563b25  mov dword ptr [ebx + 8], ecx 
00563b28  mov ecx, dword ptr [ebp - 0xd4] 
00563b2e  mov dword ptr [ebx + 0xc], ecx 
00563b31  mov ebx, dword ptr [ebp - 0xd0] 
00563b37  sub esp, 0x10 
00563b3a  mov ecx, esp 
00563b3c  mov dword ptr [ecx], ebx 
00563b3e  mov ebx, dword ptr [ebp - 0xcc] 
00563b44  mov dword ptr [ecx + 4], ebx 
00563b47  mov dword ptr [ebp - 0xc8], 0x1e 
00563b51  mov ebx, dword ptr [ebp - 0xc8] 
00563b57  mov edx, dword ptr [eax] 
00563b59  mov dword ptr [ecx + 8], ebx 
00563b5c  mov ebx, dword ptr [ebp - 0xc4] 
00563b62  push 0x42d00000 
00563b67  push eax 
00563b68  mov dword ptr [ebp - 0x104], eax 
00563b6e  mov dword ptr [ecx + 0xc], ebx 
00563b71  call dword ptr [edx + 0x268] 
00563b77  test eax, eax 
00563b79  jge 0x563b93 
00563b7b  mov edx, dword ptr [ebp - 0x104] 
00563b81  push 0x268 
00563b86  push 0x40d8e0 
00563b8b  push edx 
00563b8c  push eax 
00563b8d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563b93  lea eax, [ebp - 0x60] 
00563b96  push eax 
00563b97  lea ecx, [ebp - 0x5c] 
00563b9a  push ecx 
00563b9b  push 2 
00563b9d  call dword ptr [0x5ea300] __vbaFreeObjList
00563ba3  mov edx, dword ptr [esi] 
00563ba5  add esp, 0xc 
00563ba8  push esi 
00563ba9  call dword ptr [edx + 0x308] 
00563baf  push eax 
00563bb0  lea eax, [ebp - 0x5c] 
00563bb3  push eax 
00563bb4  call edi 
00563bb6  lea edx, [ebp - 0x60] 
00563bb9  push edx 
00563bba  mov ebx, eax 
00563bbc  mov ecx, dword ptr [ebx] 
00563bbe  push 2 
00563bc0  push ebx 
00563bc1  call dword ptr [ecx + 0x40] 
00563bc4  test eax, eax 
00563bc6  jge 0x563bd7 
00563bc8  push 0x40 
00563bca  push 0x40dadc 
00563bcf  push ebx 
00563bd0  push eax 
00563bd1  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563bd7  sub esp, 0x10 
00563bda  mov ebx, esp 
00563bdc  mov eax, dword ptr [ebp - 0x60] 
00563bdf  mov ecx, 2 
00563be4  mov dword ptr [ebx], ecx 
00563be6  mov dword ptr [ebp - 0xd0], ecx 
00563bec  mov ecx, dword ptr [ebp - 0xec] 
00563bf2  mov dword ptr [ebx + 4], ecx 
00563bf5  mov dword ptr [ebp - 0xe8], 0x10 
00563bff  mov ecx, dword ptr [ebp - 0xe8] 
00563c05  mov dword ptr [ebx + 8], ecx 
00563c08  mov ecx, dword ptr [ebp - 0xe4] 
00563c0e  mov dword ptr [ebx + 0xc], ecx 
00563c11  sub esp, 0x10 
00563c14  mov ebx, esp 
00563c16  mov ecx, 2 
00563c1b  mov dword ptr [ebx], ecx 
00563c1d  mov ecx, dword ptr [ebp - 0xdc] 
00563c23  mov dword ptr [ebx + 4], ecx 
00563c26  mov dword ptr [ebp - 0xd8], 0x11 
00563c30  mov ecx, dword ptr [ebp - 0xd8] 
00563c36  mov dword ptr [ebx + 8], ecx 
00563c39  mov ecx, dword ptr [ebp - 0xd4] 
00563c3f  mov dword ptr [ebx + 0xc], ecx 
00563c42  mov ebx, dword ptr [ebp - 0xd0] 
00563c48  sub esp, 0x10 
00563c4b  mov ecx, esp 
00563c4d  mov dword ptr [ecx], ebx 
00563c4f  mov ebx, dword ptr [ebp - 0xcc] 
00563c55  mov dword ptr [ecx + 4], ebx 
00563c58  mov dword ptr [ebp - 0xc8], 0x2e 
00563c62  mov ebx, dword ptr [ebp - 0xc8] 
00563c68  mov edx, dword ptr [eax] 
00563c6a  mov dword ptr [ecx + 8], ebx 
00563c6d  mov ebx, dword ptr [ebp - 0xc4] 
00563c73  push 0x42da0000 
00563c78  push eax 
00563c79  mov dword ptr [ebp - 0x104], eax 
00563c7f  mov dword ptr [ecx + 0xc], ebx 
00563c82  call dword ptr [edx + 0x268] 
00563c88  test eax, eax 
00563c8a  jge 0x563ca4 
00563c8c  mov edx, dword ptr [ebp - 0x104] 
00563c92  push 0x268 
00563c97  push 0x40d8e0 
00563c9c  push edx 
00563c9d  push eax 
00563c9e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563ca4  lea eax, [ebp - 0x60] 
00563ca7  push eax 
00563ca8  lea ecx, [ebp - 0x5c] 
00563cab  push ecx 
00563cac  push 2 
00563cae  call dword ptr [0x5ea300] __vbaFreeObjList
00563cb4  mov edx, dword ptr [esi] 
00563cb6  add esp, 0xc 
00563cb9  push esi 
00563cba  call dword ptr [edx + 0x308] 
00563cc0  push eax 
00563cc1  lea eax, [ebp - 0x5c] 
00563cc4  push eax 
00563cc5  call edi 
00563cc7  lea edx, [ebp - 0x60] 
00563cca  push edx 
00563ccb  mov edi, eax 
00563ccd  mov ecx, dword ptr [edi] 
00563ccf  push 6 
00563cd1  push edi 
00563cd2  call dword ptr [ecx + 0x40] 
00563cd5  test eax, eax 
00563cd7  jge 0x563ce8 
00563cd9  push 0x40 
00563cdb  push 0x40dadc 
00563ce0  push edi 
00563ce1  push eax 
00563ce2  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563ce8  sub esp, 0x10 
00563ceb  mov ebx, esp 
00563ced  mov eax, dword ptr [ebp - 0x60] 
00563cf0  mov edx, 2 
00563cf5  mov dword ptr [ebx], edx 
00563cf7  mov dword ptr [ebp - 0xd0], edx 
00563cfd  mov edx, dword ptr [ebp - 0xec] 
00563d03  mov dword ptr [ebx + 4], edx 
00563d06  mov ecx, 0x15 
00563d0b  mov dword ptr [ebx + 8], ecx 
00563d0e  mov dword ptr [ebp - 0xd8], ecx 
00563d14  mov ecx, dword ptr [ebp - 0xe4] 
00563d1a  mov dword ptr [ebx + 0xc], ecx 
00563d1d  sub esp, 0x10 
00563d20  mov edx, esp 
00563d22  mov ecx, 2 
00563d27  mov dword ptr [edx], ecx 
00563d29  mov ecx, dword ptr [ebp - 0xdc] 
00563d2f  mov dword ptr [edx + 4], ecx 
00563d32  mov ecx, dword ptr [ebp - 0xd8] 
00563d38  mov dword ptr [edx + 8], ecx 
00563d3b  mov ecx, dword ptr [ebp - 0xd4] 
00563d41  mov dword ptr [edx + 0xc], ecx 
00563d44  mov ecx, dword ptr [ebp - 0xd0] 
00563d4a  sub esp, 0x10 
00563d4d  mov edx, esp 
00563d4f  mov dword ptr [edx], ecx 
00563d51  mov ecx, dword ptr [ebp - 0xcc] 
00563d57  mov dword ptr [edx + 4], ecx 
00563d5a  mov dword ptr [ebp - 0xc8], 0x3a 
00563d64  mov ecx, dword ptr [ebp - 0xc8] 
00563d6a  mov edi, dword ptr [eax] 
00563d6c  mov dword ptr [edx + 8], ecx 
00563d6f  mov ecx, dword ptr [ebp - 0xc4] 
00563d75  push 0x42f00000 
00563d7a  push eax 
00563d7b  mov dword ptr [ebp - 0x104], eax 
00563d81  mov dword ptr [edx + 0xc], ecx 
00563d84  call dword ptr [edi + 0x268] 
00563d8a  test eax, eax 
00563d8c  jge 0x563da6 
00563d8e  mov edx, dword ptr [ebp - 0x104] 
00563d94  push 0x268 
00563d99  push 0x40d8e0 
00563d9e  push edx 
00563d9f  push eax 
00563da0  call dword ptr [0x5ea324] __vbaHresultCheckObj
00563da6  lea eax, [ebp - 0x60] 
00563da9  push eax 
00563daa  lea ecx, [ebp - 0x5c] 
00563dad  push ecx 
00563dae  push 2 
00563db0  call dword ptr [0x5ea300] __vbaFreeObjList
00563db6  add esp, 0xc 
00563db9  xor edi, edi 
00563dbb  lea edx, [ebp - 0xd0] 
00563dc1  mov ecx, 0x5e0224 
00563dc6  mov dword ptr [ebp - 0xc8], edi 
00563dcc  mov dword ptr [ebp - 0xd0], 2 
00563dd6  call dword ptr [0x5ea2cc] __vbaVarMove
00563ddc  mov word ptr [esi + 0x34], 0xffff 
00563de2  mov dword ptr [ebp - 4], edi 
00563de5  wait  
00563de6  push 0x563e68 
00563deb  jmp 0x563e57 
00563ded  lea edx, [ebp - 0x58] 
00563df0  push edx 
00563df1  lea eax, [ebp - 0x54] 
00563df4  push eax 
00563df5  lea ecx, [ebp - 0x50] 
00563df8  push ecx 
00563df9  lea edx, [ebp - 0x4c] 
00563dfc  push edx 
00563dfd  push 4 
00563dff  call dword ptr [0x5ea484] __vbaFreeStrList
00563e05  add esp, 0x14 
00563e08  lea eax, [ebp - 0x70] 
00563e0b  push eax 
00563e0c  lea ecx, [ebp - 0x6c] 
00563e0f  push ecx 
00563e10  lea edx, [ebp - 0x68] 
00563e13  push edx 
00563e14  lea eax, [ebp - 0x64] 
00563e17  push eax 
00563e18  lea ecx, [ebp - 0x60] 
00563e1b  push ecx 
00563e1c  lea edx, [ebp - 0x5c] 
00563e1f  push edx 
00563e20  push 6 
00563e22  call dword ptr [0x5ea300] __vbaFreeObjList
00563e28  add esp, 0x1c 
00563e2b  lea eax, [ebp - 0xc0] 
00563e31  push eax 
00563e32  lea ecx, [ebp - 0xb0] 
00563e38  push ecx 
00563e39  lea edx, [ebp - 0xa0] 
00563e3f  push edx 
00563e40  lea eax, [ebp - 0x90] 
00563e46  push eax 
00563e47  lea ecx, [ebp - 0x80] 
00563e4a  push ecx 
00563e4b  push 5 
00563e4d  call dword ptr [0x5ea2f0] __vbaFreeVarList
00563e53  add esp, 0x18 
00563e56  ret  
00563e57  mov esi, dword ptr [0x5ea2d8] 
00563e5d  lea ecx, [ebp - 0x34] 
00563e60  call esi 
00563e62  lea ecx, [ebp - 0x48] 
00563e65  jmp esi 
00563e67  ret  
00563e68  mov eax, dword ptr [ebp + 8] 
00563e6b  mov edx, dword ptr [eax] 
00563e6d  push eax 
00563e6e  call dword ptr [edx + 8] 
00563e71  mov ecx, dword ptr [ebp - 0x14] 
00563e74  mov eax, dword ptr [ebp - 4] 
00563e77  pop edi 
00563e78  pop esi 
00563e79  mov dword ptr fs:[0], ecx 
00563e80  pop ebx 
00563e81  mov esp, ebp 
00563e83  pop ebp 
00563e84  ret 4 
00563e87  call dword ptr [0x5ea458] __vbaErrorOverflow
00563e8d  nop  
00563e8e  nop  
00563e8f  nop  
