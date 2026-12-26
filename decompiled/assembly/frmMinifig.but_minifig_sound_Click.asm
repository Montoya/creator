0058ab30  push ebp 
0058ab31  mov ebp, esp 
0058ab33  sub esp, 0xc 
0058ab36  push 0x402376 
0058ab3b  mov eax, dword ptr fs:[0] 
0058ab41  push eax 
0058ab42  mov dword ptr fs:[0], esp 
0058ab49  sub esp, 0xac 
0058ab4f  push ebx 
0058ab50  push esi 
0058ab51  mov esi, dword ptr [ebp + 8] 
0058ab54  push edi 
0058ab55  mov eax, esi 
0058ab57  and esi, 0xfffffffe 
0058ab5a  mov ecx, dword ptr [esi] 
0058ab5c  mov dword ptr [ebp - 0xc], esp 
0058ab5f  and eax, 1 
0058ab62  mov dword ptr [ebp - 8], 0x4017d0 
0058ab69  push esi 
0058ab6a  mov dword ptr [ebp - 4], eax 
0058ab6d  mov dword ptr [ebp + 8], esi 
0058ab70  call dword ptr [ecx + 4] 
0058ab73  xor ebx, ebx 
0058ab75  push 0x5e017c 
0058ab7a  lea edx, [ebp - 0x70] 
0058ab7d  mov dword ptr [ebp - 0x70], ebx 
0058ab80  push edx 
0058ab81  mov dword ptr [ebp - 0x24], ebx 
0058ab84  mov dword ptr [ebp - 0x28], ebx 
0058ab87  mov dword ptr [ebp - 0x2c], ebx 
0058ab8a  mov dword ptr [ebp - 0x30], ebx 
0058ab8d  mov dword ptr [ebp - 0x34], ebx 
0058ab90  mov dword ptr [ebp - 0x38], ebx 
0058ab93  mov dword ptr [ebp - 0x3c], ebx 
0058ab96  mov dword ptr [ebp - 0x40], ebx 
0058ab99  mov dword ptr [ebp - 0x50], ebx 
0058ab9c  mov dword ptr [ebp - 0x60], ebx 
0058ab9f  mov dword ptr [ebp - 0x80], ebx 
0058aba2  mov dword ptr [ebp - 0x90], ebx 
0058aba8  mov dword ptr [ebp - 0x94], ebx 
0058abae  mov dword ptr [ebp - 0x68], 1 
0058abb5  mov dword ptr [ebp - 0x70], 0x8002 
0058abbc  call dword ptr [0x5ea3c0] __vbaVarTstEq
0058abc2  test ax, ax 
0058abc5  mov eax, dword ptr [ebp + 0xc] 
0058abc8  je 0x58aca5 
0058abce  mov di, word ptr [eax] 
0058abd1  xor ecx, ecx 
0058abd3  cmp di, 3 
0058abd7  setne cl 
0058abda  xor edx, edx 
0058abdc  cmp di, 4 
0058abe0  setne dl 
0058abe3  and ecx, edx 
0058abe5  neg ecx 
0058abe7  sbb ecx, ecx 
0058abe9  xor eax, eax 
0058abeb  neg ecx 
0058abed  cmp di, 5 
0058abf1  setne al 
0058abf4  test eax, ecx 
0058abf6  jne 0x58b826 
0058abfc  mov ecx, dword ptr [esi] 
0058abfe  push esi 
0058abff  call dword ptr [ecx + 0x310] 
0058ac05  push eax 
0058ac06  lea edx, [ebp - 0x34] 
0058ac09  push edx 
0058ac0a  call dword ptr [0x5ea358] __vbaObjSet
0058ac10  mov edx, dword ptr [ebp + 0xc] 
0058ac13  lea ecx, [ebp - 0x38] 
0058ac16  push ecx 
0058ac17  xor ecx, ecx 
0058ac19  mov cx, word ptr [edx] 
0058ac1c  mov esi, eax 
0058ac1e  mov eax, dword ptr [esi] 
0058ac20  push ecx 
0058ac21  push esi 
0058ac22  call dword ptr [eax + 0x40] 
0058ac25  cmp eax, ebx 
0058ac27  jge 0x58ac38 
0058ac29  push 0x40 
0058ac2b  push 0x40dadc 
0058ac30  push esi 
0058ac31  push eax 
0058ac32  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ac38  mov eax, dword ptr [ebp - 0x38] 
0058ac3b  mov edx, dword ptr [eax] 
0058ac3d  lea ecx, [ebp - 0x94] 
0058ac43  push ecx 
0058ac44  push eax 
0058ac45  mov esi, eax 
0058ac47  call dword ptr [edx + 0xe8] 
0058ac4d  cmp eax, ebx 
0058ac4f  jge 0x58ac63 
0058ac51  push 0xe8 
0058ac56  push 0x40c980 
0058ac5b  push esi 
0058ac5c  push eax 
0058ac5d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ac63  mov edx, dword ptr [ebp - 0x94] 
0058ac69  push edx 
0058ac6a  call dword ptr [0x5ea2c8] __vbaStrI4
0058ac70  mov edx, eax 
0058ac72  lea ecx, [ebp - 0x28] 
0058ac75  call dword ptr [0x5ea4e8] __vbaStrMove
0058ac7b  lea eax, [ebp - 0x28] 
0058ac7e  push eax 
0058ac7f  call 0x5b0550 
0058ac84  lea ecx, [ebp - 0x28] 
0058ac87  call dword ptr [0x5ea510] __vbaFreeStr
0058ac8d  lea ecx, [ebp - 0x38] 
0058ac90  push ecx 
0058ac91  lea edx, [ebp - 0x34] 
0058ac94  push edx 
0058ac95  push 2 
0058ac97  call dword ptr [0x5ea300] __vbaFreeObjList
0058ac9d  add esp, 0xc 
0058aca0  jmp 0x58b826 
0058aca5  cmp word ptr [eax], 3 
0058aca9  jge 0x58af59 
0058acaf  mov ecx, dword ptr [esi] 
0058acb1  push esi 
0058acb2  call dword ptr [ecx + 0x304] 
0058acb8  push eax 
0058acb9  lea edx, [ebp - 0x34] 
0058acbc  push edx 
0058acbd  call dword ptr [0x5ea358] __vbaObjSet
0058acc3  mov edx, dword ptr [ebp + 0xc] 
0058acc6  lea ecx, [ebp - 0x38] 
0058acc9  push ecx 
0058acca  xor ecx, ecx 
0058accc  mov cx, word ptr [edx] 
0058accf  mov edi, eax 
0058acd1  mov eax, dword ptr [edi] 
0058acd3  push ecx 
0058acd4  push edi 
0058acd5  call dword ptr [eax + 0x40] 
0058acd8  cmp eax, ebx 
0058acda  jge 0x58acef 
0058acdc  mov ebx, dword ptr [0x5ea324] 
0058ace2  push 0x40 
0058ace4  push 0x40dadc 
0058ace9  push edi 
0058acea  push eax 
0058aceb  call ebx 
0058aced  jmp 0x58acf5 
0058acef  mov ebx, dword ptr [0x5ea324] 
0058acf5  mov eax, dword ptr [ebp - 0x38] 
0058acf8  mov edx, dword ptr [eax] 
0058acfa  lea ecx, [ebp - 0x28] 
0058acfd  push ecx 
0058acfe  push eax 
0058acff  mov edi, eax 
0058ad01  call dword ptr [edx + 0x50] 
0058ad04  test eax, eax 
0058ad06  jge 0x58ad13 
0058ad08  push 0x50 
0058ad0a  push 0x40dec4 
0058ad0f  push edi 
0058ad10  push eax 
0058ad11  call ebx 
0058ad13  mov edx, dword ptr [ebp - 0x28] 
0058ad16  push edx 
0058ad17  push 0x410234 
0058ad1c  call dword ptr [0x5ea3bc] __vbaStrCmp
0058ad22  mov edi, eax 
0058ad24  neg edi 
0058ad26  sbb edi, edi 
0058ad28  neg edi 
0058ad2a  lea ecx, [ebp - 0x28] 
0058ad2d  neg edi 
0058ad2f  call dword ptr [0x5ea510] __vbaFreeStr
0058ad35  lea eax, [ebp - 0x38] 
0058ad38  push eax 
0058ad39  lea ecx, [ebp - 0x34] 
0058ad3c  push ecx 
0058ad3d  push 2 
0058ad3f  call dword ptr [0x5ea300] __vbaFreeObjList
0058ad45  add esp, 0xc 
0058ad48  test di, di 
0058ad4b  je 0x58b824 
0058ad51  mov edx, dword ptr [esi] 
0058ad53  push esi 
0058ad54  call dword ptr [edx + 0x304] 
0058ad5a  push eax 
0058ad5b  lea eax, [ebp - 0x34] 
0058ad5e  push eax 
0058ad5f  call dword ptr [0x5ea358] __vbaObjSet
0058ad65  mov esi, eax 
0058ad67  mov eax, dword ptr [ebp + 0xc] 
0058ad6a  mov ecx, dword ptr [esi] 
0058ad6c  lea edx, [ebp - 0x38] 
0058ad6f  push edx 
0058ad70  xor edx, edx 
0058ad72  mov dx, word ptr [eax] 
0058ad75  push edx 
0058ad76  push esi 
0058ad77  call dword ptr [ecx + 0x40] 
0058ad7a  test eax, eax 
0058ad7c  jge 0x58ad89 
0058ad7e  push 0x40 
0058ad80  push 0x40dadc 
0058ad85  push esi 
0058ad86  push eax 
0058ad87  call ebx 
0058ad89  mov eax, dword ptr [ebp - 0x38] 
0058ad8c  mov ecx, dword ptr [eax] 
0058ad8e  lea edx, [ebp - 0x28] 
0058ad91  push edx 
0058ad92  push eax 
0058ad93  mov esi, eax 
0058ad95  call dword ptr [ecx + 0x50] 
0058ad98  test eax, eax 
0058ad9a  jge 0x58ada7 
0058ad9c  push 0x50 
0058ad9e  push 0x40dec4 
0058ada3  push esi 
0058ada4  push eax 
0058ada5  call ebx 
0058ada7  mov eax, dword ptr [0x5e0074] 
0058adac  mov esi, dword ptr [0x5ea318] 
0058adb2  push eax 
0058adb3  push 0x410244 
0058adb8  call esi 
0058adba  mov edi, dword ptr [0x5ea4e8] 
0058adc0  mov edx, eax 
0058adc2  lea ecx, [ebp - 0x2c] 
0058adc5  call edi 
0058adc7  mov ecx, dword ptr [ebp - 0x28] 
0058adca  push eax 
0058adcb  push ecx 
0058adcc  call esi 
0058adce  mov edx, eax 
0058add0  lea ecx, [ebp - 0x30] 
0058add3  call edi 
0058add5  push eax 
0058add6  push 0x410264 
0058addb  call esi 
0058addd  mov dword ptr [ebp - 0x48], eax 
0058ade0  mov eax, dword ptr [0x5e0628] 
0058ade5  test eax, eax 
0058ade7  mov dword ptr [ebp - 0x50], 8 
0058adee  jne 0x58ae05 
0058adf0  push 0x5e0628 
0058adf5  push 0x402d6c 
0058adfa  call dword ptr [0x5ea460] __vbaNew2
0058ae00  mov eax, dword ptr [0x5e0628] 
0058ae05  mov ecx, dword ptr [ebp - 0x50] 
0058ae08  sub esp, 0x10 
0058ae0b  mov edx, esp 
0058ae0d  mov dword ptr [edx], ecx 
0058ae0f  mov ecx, dword ptr [ebp - 0x4c] 
0058ae12  mov dword ptr [edx + 4], ecx 
0058ae15  mov ecx, dword ptr [ebp - 0x48] 
0058ae18  mov dword ptr [edx + 8], ecx 
0058ae1b  mov ecx, dword ptr [ebp - 0x44] 
0058ae1e  push 1 
0058ae20  push 1 
0058ae22  mov dword ptr [edx + 0xc], ecx 
0058ae25  mov edx, dword ptr [eax] 
0058ae27  push eax 
0058ae28  call dword ptr [edx + 0x2fc] 
0058ae2e  push eax 
0058ae2f  lea eax, [ebp - 0x3c] 
0058ae32  push eax 
0058ae33  call dword ptr [0x5ea358] __vbaObjSet
0058ae39  push eax 
0058ae3a  lea ecx, [ebp - 0x60] 
0058ae3d  push ecx 
0058ae3e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058ae44  mov esi, dword ptr [0x5ea4a0] 
0058ae4a  add esp, 0x20 
0058ae4d  push eax 
0058ae4e  call esi 
0058ae50  mov edi, 3 
0058ae55  lea edx, [ebp - 0x70] 
0058ae58  lea ecx, [ebp - 0x24] 
0058ae5b  mov dword ptr [ebp - 0x68], eax 
0058ae5e  mov dword ptr [ebp - 0x70], edi 
0058ae61  call dword ptr [0x5ea2cc] __vbaVarMove
0058ae67  lea edx, [ebp - 0x30] 
0058ae6a  push edx 
0058ae6b  lea eax, [ebp - 0x28] 
0058ae6e  push eax 
0058ae6f  lea ecx, [ebp - 0x2c] 
0058ae72  push ecx 
0058ae73  push edi 
0058ae74  call dword ptr [0x5ea484] __vbaFreeStrList
0058ae7a  add esp, 0x10 
0058ae7d  lea edx, [ebp - 0x3c] 
0058ae80  push edx 
0058ae81  lea eax, [ebp - 0x38] 
0058ae84  push eax 
0058ae85  lea ecx, [ebp - 0x34] 
0058ae88  push ecx 
0058ae89  push edi 
0058ae8a  call dword ptr [0x5ea300] __vbaFreeObjList
0058ae90  add esp, 0x10 
0058ae93  lea edx, [ebp - 0x60] 
0058ae96  push edx 
0058ae97  lea eax, [ebp - 0x50] 
0058ae9a  push eax 
0058ae9b  push 2 
0058ae9d  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058aea3  add esp, 0xc 
0058aea6  lea ecx, [ebp - 0x24] 
0058aea9  push ecx 
0058aeaa  call esi 
0058aeac  mov dword ptr [ebp - 0x68], eax 
0058aeaf  mov eax, dword ptr [0x5e0628] 
0058aeb4  or esi, 0xffffffff 
0058aeb7  or ebx, 0xffffffff 
0058aeba  test eax, eax 
0058aebc  mov dword ptr [ebp - 0x70], edi 
0058aebf  jne 0x58aed6 
0058aec1  push 0x5e0628 
0058aec6  push 0x402d6c 
0058aecb  call dword ptr [0x5ea460] __vbaNew2
0058aed1  mov eax, dword ptr [0x5e0628] 
0058aed6  mov ecx, dword ptr [ebp - 0x70] 
0058aed9  sub esp, 0x10 
0058aedc  mov edx, esp 
0058aede  mov dword ptr [edx], ecx 
0058aee0  mov ecx, dword ptr [ebp - 0x6c] 
0058aee3  mov dword ptr [edx + 4], ecx 
0058aee6  mov ecx, dword ptr [ebp - 0x68] 
0058aee9  mov dword ptr [edx + 8], ecx 
0058aeec  mov ecx, dword ptr [ebp - 0x64] 
0058aeef  mov dword ptr [edx + 0xc], ecx 
0058aef2  mov ecx, dword ptr [ebp - 0x7c] 
0058aef5  sub esp, 0x10 
0058aef8  mov edx, esp 
0058aefa  mov dword ptr [edx], edi 
0058aefc  mov dword ptr [edx + 4], ecx 
0058aeff  mov ecx, dword ptr [ebp - 0x74] 
0058af02  mov dword ptr [edx + 8], esi 
0058af05  mov dword ptr [edx + 0xc], ecx 
0058af08  sub esp, 0x10 
0058af0b  mov edx, esp 
0058af0d  mov ecx, 3 
0058af12  mov dword ptr [edx], ecx 
0058af14  mov ecx, dword ptr [ebp - 0x8c] 
0058af1a  mov dword ptr [edx + 4], ecx 
0058af1d  mov ecx, dword ptr [ebp - 0x84] 
0058af23  push 3 
0058af25  mov dword ptr [edx + 8], ebx 
0058af28  push 0xa 
0058af2a  mov dword ptr [edx + 0xc], ecx 
0058af2d  mov edx, dword ptr [eax] 
0058af2f  push eax 
0058af30  call dword ptr [edx + 0x2fc] 
0058af36  push eax 
0058af37  lea eax, [ebp - 0x34] 
0058af3a  push eax 
0058af3b  call dword ptr [0x5ea358] __vbaObjSet
0058af41  push eax 
0058af42  call dword ptr [0x5ea2e4] __vbaLateIdCall
0058af48  add esp, 0x3c 
0058af4b  lea ecx, [ebp - 0x34] 
0058af4e  call dword ptr [0x5ea514] __vbaFreeObj
0058af54  jmp 0x58b824 
0058af59  cmp dword ptr [0x5e0574], ebx 
0058af5f  jne 0x58af71 
0058af61  push 0x5e0574 
0058af66  push 0x402f1c 
0058af6b  call dword ptr [0x5ea460] __vbaNew2
0058af71  mov edi, dword ptr [0x5e0574] 
0058af77  mov edx, 0x5e0438 
0058af7c  lea ecx, [ebp - 0x50] 
0058af7f  call dword ptr [0x5ea4d0] __vbaVarCopy
0058af85  mov ecx, dword ptr [edi] 
0058af87  lea edx, [ebp - 0x50] 
0058af8a  push edx 
0058af8b  push edi 
0058af8c  call dword ptr [ecx + 0x6fc] 
0058af92  cmp eax, ebx 
0058af94  jge 0x58afa8 
0058af96  push 0x6fc 
0058af9b  push 0x40cbb8 
0058afa0  push edi 
0058afa1  push eax 
0058afa2  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058afa8  lea ecx, [ebp - 0x50] 
0058afab  call dword ptr [0x5ea2d8] __vbaFreeVar
0058afb1  mov eax, dword ptr [esi] 
0058afb3  push esi 
0058afb4  call dword ptr [eax + 0x300] 
0058afba  push eax 
0058afbb  lea ecx, [ebp - 0x34] 
0058afbe  push ecx 
0058afbf  call dword ptr [0x5ea358] __vbaObjSet
0058afc5  mov edx, dword ptr [ebp + 0xc] 
0058afc8  mov edi, eax 
0058afca  mov ebx, dword ptr [edi] 
0058afcc  xor eax, eax 
0058afce  mov ax, word ptr [edx] 
0058afd1  push eax 
0058afd2  call dword ptr [0x5ea2b8] __vbaStrI2
0058afd8  mov edx, eax 
0058afda  lea ecx, [ebp - 0x28] 
0058afdd  call dword ptr [0x5ea4e8] __vbaStrMove
0058afe3  push eax 
0058afe4  push edi 
0058afe5  call dword ptr [ebx + 0x74] 
0058afe8  test eax, eax 
0058afea  jge 0x58afff 
0058afec  mov ebx, dword ptr [0x5ea324] 
0058aff2  push 0x74 
0058aff4  push 0x40e0fc 
0058aff9  push edi 
0058affa  push eax 
0058affb  call ebx 
0058affd  jmp 0x58b005 
0058afff  mov ebx, dword ptr [0x5ea324] 
0058b005  lea ecx, [ebp - 0x28] 
0058b008  call dword ptr [0x5ea510] __vbaFreeStr
0058b00e  lea ecx, [ebp - 0x34] 
0058b011  call dword ptr [0x5ea514] __vbaFreeObj
0058b017  mov ecx, dword ptr [esi] 
0058b019  push esi 
0058b01a  call dword ptr [ecx + 0x300] 
0058b020  push eax 
0058b021  lea edx, [ebp - 0x34] 
0058b024  push edx 
0058b025  call dword ptr [0x5ea358] __vbaObjSet
0058b02b  mov edi, eax 
0058b02d  mov eax, dword ptr [edi] 
0058b02f  push -1 
0058b031  push edi 
0058b032  call dword ptr [eax + 0x5c] 
0058b035  test eax, eax 
0058b037  jge 0x58b044 
0058b039  push 0x5c 
0058b03b  push 0x40e0fc 
0058b040  push edi 
0058b041  push eax 
0058b042  call ebx 
0058b044  lea ecx, [ebp - 0x34] 
0058b047  call dword ptr [0x5ea514] __vbaFreeObj
0058b04d  mov ecx, dword ptr [esi] 
0058b04f  push esi 
0058b050  call dword ptr [ecx + 0x304] 
0058b056  push eax 
0058b057  lea edx, [ebp - 0x34] 
0058b05a  push edx 
0058b05b  call dword ptr [0x5ea358] __vbaObjSet
0058b061  mov edx, dword ptr [ebp + 0xc] 
0058b064  lea ecx, [ebp - 0x38] 
0058b067  push ecx 
0058b068  mov cx, word ptr [edx] 
0058b06b  sub cx, 3 
0058b06f  jo 0x58b8a5 
0058b075  mov edi, eax 
0058b077  mov eax, dword ptr [edi] 
0058b079  push ecx 
0058b07a  push edi 
0058b07b  call dword ptr [eax + 0x40] 
0058b07e  test eax, eax 
0058b080  jge 0x58b08d 
0058b082  push 0x40 
0058b084  push 0x40dadc 
0058b089  push edi 
0058b08a  push eax 
0058b08b  call ebx 
0058b08d  mov eax, dword ptr [ebp - 0x38] 
0058b090  mov edx, dword ptr [eax] 
0058b092  lea ecx, [ebp - 0x28] 
0058b095  push ecx 
0058b096  push eax 
0058b097  mov edi, eax 
0058b099  call dword ptr [edx + 0x50] 
0058b09c  test eax, eax 
0058b09e  jge 0x58b0ab 
0058b0a0  push 0x50 
0058b0a2  push 0x40dec4 
0058b0a7  push edi 
0058b0a8  push eax 
0058b0a9  call ebx 
0058b0ab  mov edx, dword ptr [ebp - 0x28] 
0058b0ae  push edx 
0058b0af  push 0x410234 
0058b0b4  call dword ptr [0x5ea3bc] __vbaStrCmp
0058b0ba  mov edi, eax 
0058b0bc  neg edi 
0058b0be  sbb edi, edi 
0058b0c0  inc edi 
0058b0c1  lea ecx, [ebp - 0x28] 
0058b0c4  neg edi 
0058b0c6  call dword ptr [0x5ea510] __vbaFreeStr
0058b0cc  lea eax, [ebp - 0x38] 
0058b0cf  push eax 
0058b0d0  lea ecx, [ebp - 0x34] 
0058b0d3  push ecx 
0058b0d4  push 2 
0058b0d6  call dword ptr [0x5ea300] __vbaFreeObjList
0058b0dc  add esp, 0xc 
0058b0df  test di, di 
0058b0e2  je 0x58b141 
0058b0e4  mov edx, dword ptr [esi] 
0058b0e6  push esi 
0058b0e7  call dword ptr [edx + 0x304] 
0058b0ed  push eax 
0058b0ee  lea eax, [ebp - 0x34] 
0058b0f1  push eax 
0058b0f2  call dword ptr [0x5ea358] __vbaObjSet
0058b0f8  mov edi, eax 
0058b0fa  mov eax, dword ptr [ebp + 0xc] 
0058b0fd  mov ecx, dword ptr [edi] 
0058b0ff  lea edx, [ebp - 0x38] 
0058b102  push edx 
0058b103  mov dx, word ptr [eax] 
0058b106  sub dx, 3 
0058b10a  jo 0x58b8a5 
0058b110  push edx 
0058b111  push edi 
0058b112  call dword ptr [ecx + 0x40] 
0058b115  test eax, eax 
0058b117  jge 0x58b124 
0058b119  push 0x40 
0058b11b  push 0x40dadc 
0058b120  push edi 
0058b121  push eax 
0058b122  call ebx 
0058b124  mov eax, dword ptr [ebp - 0x38] 
0058b127  mov ecx, dword ptr [eax] 
0058b129  push 0x410274 
0058b12e  push eax 
0058b12f  mov edi, eax 
0058b131  call dword ptr [ecx + 0x54] 
0058b134  test eax, eax 
0058b136  jge 0x58b36b 
0058b13c  jmp 0x58b360 
0058b141  mov ecx, dword ptr [esi] 
0058b143  push esi 
0058b144  call dword ptr [ecx + 0x304] 
0058b14a  push eax 
0058b14b  lea edx, [ebp - 0x3c] 
0058b14e  push edx 
0058b14f  call dword ptr [0x5ea358] __vbaObjSet
0058b155  mov edx, dword ptr [ebp + 0xc] 
0058b158  lea ecx, [ebp - 0x40] 
0058b15b  push ecx 
0058b15c  mov cx, word ptr [edx] 
0058b15f  sub cx, 3 
0058b163  jo 0x58b8a5 
0058b169  mov edi, eax 
0058b16b  mov eax, dword ptr [edi] 
0058b16d  push ecx 
0058b16e  push edi 
0058b16f  call dword ptr [eax + 0x40] 
0058b172  test eax, eax 
0058b174  jge 0x58b181 
0058b176  push 0x40 
0058b178  push 0x40dadc 
0058b17d  push edi 
0058b17e  push eax 
0058b17f  call ebx 
0058b181  mov edx, dword ptr [ebp - 0x40] 
0058b184  mov eax, dword ptr [esi] 
0058b186  push esi 
0058b187  mov dword ptr [ebp - 0xb0], edx 
0058b18d  call dword ptr [eax + 0x304] 
0058b193  push eax 
0058b194  lea ecx, [ebp - 0x34] 
0058b197  push ecx 
0058b198  call dword ptr [0x5ea358] __vbaObjSet
0058b19e  mov ecx, dword ptr [ebp + 0xc] 
0058b1a1  mov edi, eax 
0058b1a3  mov edx, dword ptr [edi] 
0058b1a5  lea eax, [ebp - 0x38] 
0058b1a8  push eax 
0058b1a9  mov ax, word ptr [ecx] 
0058b1ac  sub ax, 3 
0058b1b0  jo 0x58b8a5 
0058b1b6  push eax 
0058b1b7  push edi 
0058b1b8  call dword ptr [edx + 0x40] 
0058b1bb  test eax, eax 
0058b1bd  jge 0x58b1ca 
0058b1bf  push 0x40 
0058b1c1  push 0x40dadc 
0058b1c6  push edi 
0058b1c7  push eax 
0058b1c8  call ebx 
0058b1ca  mov eax, dword ptr [ebp - 0x38] 
0058b1cd  mov ecx, dword ptr [eax] 
0058b1cf  lea edx, [ebp - 0x28] 
0058b1d2  push edx 
0058b1d3  push eax 
0058b1d4  mov edi, eax 
0058b1d6  call dword ptr [ecx + 0x50] 
0058b1d9  test eax, eax 
0058b1db  jge 0x58b1e8 
0058b1dd  push 0x50 
0058b1df  push 0x40dec4 
0058b1e4  push edi 
0058b1e5  push eax 
0058b1e6  call ebx 
0058b1e8  mov ecx, dword ptr [ebp - 0x28] 
0058b1eb  mov eax, dword ptr [ebp - 0xb0] 
0058b1f1  mov edi, dword ptr [eax] 
0058b1f3  push ecx 
0058b1f4  call dword ptr [0x5ea518] rtcR8ValFromBstr
0058b1fa  fsub qword ptr [0x4017c8] 
0058b200  sub esp, 8 
0058b203  fnstsw ax 
0058b205  test al, 0xd 
0058b207  jne 0x58b8a0 
0058b20d  fstp qword ptr [esp] 
0058b210  call dword ptr [0x5ea3ec] __vbaStrR8
0058b216  mov edx, eax 
0058b218  lea ecx, [ebp - 0x2c] 
0058b21b  call dword ptr [0x5ea4e8] __vbaStrMove
0058b221  mov dword ptr [ebp - 0xc0], edi 
0058b227  mov edi, dword ptr [ebp - 0xb0] 
0058b22d  mov edx, dword ptr [ebp - 0xc0] 
0058b233  push eax 
0058b234  push edi 
0058b235  call dword ptr [edx + 0x54] 
0058b238  test eax, eax 
0058b23a  jge 0x58b247 
0058b23c  push 0x54 
0058b23e  push 0x40dec4 
0058b243  push edi 
0058b244  push eax 
0058b245  call ebx 
0058b247  lea eax, [ebp - 0x2c] 
0058b24a  push eax 
0058b24b  lea ecx, [ebp - 0x28] 
0058b24e  push ecx 
0058b24f  push 2 
0058b251  call dword ptr [0x5ea484] __vbaFreeStrList
0058b257  add esp, 0xc 
0058b25a  lea edx, [ebp - 0x40] 
0058b25d  push edx 
0058b25e  lea eax, [ebp - 0x3c] 
0058b261  push eax 
0058b262  lea ecx, [ebp - 0x38] 
0058b265  push ecx 
0058b266  lea edx, [ebp - 0x34] 
0058b269  push edx 
0058b26a  push 4 
0058b26c  call dword ptr [0x5ea300] __vbaFreeObjList
0058b272  mov eax, dword ptr [esi] 
0058b274  add esp, 0x14 
0058b277  push esi 
0058b278  call dword ptr [eax + 0x304] 
0058b27e  push eax 
0058b27f  lea ecx, [ebp - 0x34] 
0058b282  push ecx 
0058b283  call dword ptr [0x5ea358] __vbaObjSet
0058b289  mov ecx, dword ptr [ebp + 0xc] 
0058b28c  mov edi, eax 
0058b28e  mov edx, dword ptr [edi] 
0058b290  lea eax, [ebp - 0x38] 
0058b293  push eax 
0058b294  mov ax, word ptr [ecx] 
0058b297  sub ax, 3 
0058b29b  jo 0x58b8a5 
0058b2a1  push eax 
0058b2a2  push edi 
0058b2a3  call dword ptr [edx + 0x40] 
0058b2a6  test eax, eax 
0058b2a8  jge 0x58b2b5 
0058b2aa  push 0x40 
0058b2ac  push 0x40dadc 
0058b2b1  push edi 
0058b2b2  push eax 
0058b2b3  call ebx 
0058b2b5  mov eax, dword ptr [ebp - 0x38] 
0058b2b8  mov ecx, dword ptr [eax] 
0058b2ba  lea edx, [ebp - 0x28] 
0058b2bd  push edx 
0058b2be  push eax 
0058b2bf  mov edi, eax 
0058b2c1  call dword ptr [ecx + 0x50] 
0058b2c4  test eax, eax 
0058b2c6  jge 0x58b2d3 
0058b2c8  push 0x50 
0058b2ca  push 0x40dec4 
0058b2cf  push edi 
0058b2d0  push eax 
0058b2d1  call ebx 
0058b2d3  mov eax, dword ptr [ebp - 0x28] 
0058b2d6  push eax 
0058b2d7  push 0x41027c 
0058b2dc  call dword ptr [0x5ea3bc] __vbaStrCmp
0058b2e2  mov edi, eax 
0058b2e4  neg edi 
0058b2e6  sbb edi, edi 
0058b2e8  inc edi 
0058b2e9  lea ecx, [ebp - 0x28] 
0058b2ec  neg edi 
0058b2ee  call dword ptr [0x5ea510] __vbaFreeStr
0058b2f4  lea ecx, [ebp - 0x38] 
0058b2f7  push ecx 
0058b2f8  lea edx, [ebp - 0x34] 
0058b2fb  push edx 
0058b2fc  push 2 
0058b2fe  call dword ptr [0x5ea300] __vbaFreeObjList
0058b304  add esp, 0xc 
0058b307  test di, di 
0058b30a  je 0x58b37e 
0058b30c  mov eax, dword ptr [esi] 
0058b30e  push esi 
0058b30f  call dword ptr [eax + 0x304] 
0058b315  push eax 
0058b316  lea ecx, [ebp - 0x34] 
0058b319  push ecx 
0058b31a  call dword ptr [0x5ea358] __vbaObjSet
0058b320  mov ecx, dword ptr [ebp + 0xc] 
0058b323  mov edi, eax 
0058b325  mov edx, dword ptr [edi] 
0058b327  lea eax, [ebp - 0x38] 
0058b32a  push eax 
0058b32b  mov ax, word ptr [ecx] 
0058b32e  sub ax, 3 
0058b332  jo 0x58b8a5 
0058b338  push eax 
0058b339  push edi 
0058b33a  call dword ptr [edx + 0x40] 
0058b33d  test eax, eax 
0058b33f  jge 0x58b34c 
0058b341  push 0x40 
0058b343  push 0x40dadc 
0058b348  push edi 
0058b349  push eax 
0058b34a  call ebx 
0058b34c  mov eax, dword ptr [ebp - 0x38] 
0058b34f  mov ecx, dword ptr [eax] 
0058b351  push 0x410284 
0058b356  push eax 
0058b357  mov edi, eax 
0058b359  call dword ptr [ecx + 0x54] 
0058b35c  test eax, eax 
0058b35e  jge 0x58b36b 
0058b360  push 0x54 
0058b362  push 0x40dec4 
0058b367  push edi 
0058b368  push eax 
0058b369  call ebx 
0058b36b  lea edx, [ebp - 0x38] 
0058b36e  push edx 
0058b36f  lea eax, [ebp - 0x34] 
0058b372  push eax 
0058b373  push 2 
0058b375  call dword ptr [0x5ea300] __vbaFreeObjList
0058b37b  add esp, 0xc 
0058b37e  mov eax, dword ptr [0x5e0588] 
0058b383  test eax, eax 
0058b385  jne 0x58b397 
0058b387  push 0x5e0588 
0058b38c  push 0x4090f8 
0058b391  call dword ptr [0x5ea460] __vbaNew2
0058b397  mov edi, dword ptr [0x5e0588] 
0058b39d  mov ecx, dword ptr [edi] 
0058b39f  lea edx, [ebp - 0x50] 
0058b3a2  push edx 
0058b3a3  push edi 
0058b3a4  call dword ptr [ecx + 0x754] 
0058b3aa  test eax, eax 
0058b3ac  jge 0x58b3bc 
0058b3ae  push 0x754 
0058b3b3  push 0x40cc9c 
0058b3b8  push edi 
0058b3b9  push eax 
0058b3ba  call ebx 
0058b3bc  lea eax, [ebp - 0x50] 
0058b3bf  push eax 
0058b3c0  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058b3c6  mov ecx, dword ptr [esi] 
0058b3c8  mov dword ptr [ebp - 0x58], eax 
0058b3cb  mov eax, 8 
0058b3d0  push esi 
0058b3d1  mov dword ptr [ebp - 0x60], eax 
0058b3d4  mov dword ptr [ebp - 0x68], 0x410294 
0058b3db  mov dword ptr [ebp - 0x70], eax 
0058b3de  call dword ptr [ecx + 0x304] 
0058b3e4  push eax 
0058b3e5  lea edx, [ebp - 0x34] 
0058b3e8  push edx 
0058b3e9  call dword ptr [0x5ea358] __vbaObjSet
0058b3ef  lea ecx, [ebp - 0x38] 
0058b3f2  push ecx 
0058b3f3  mov edi, eax 
0058b3f5  mov eax, dword ptr [edi] 
0058b3f7  push 0 
0058b3f9  push edi 
0058b3fa  call dword ptr [eax + 0x40] 
0058b3fd  test eax, eax 
0058b3ff  jge 0x58b40c 
0058b401  push 0x40 
0058b403  push 0x40dadc 
0058b408  push edi 
0058b409  push eax 
0058b40a  call ebx 
0058b40c  mov eax, dword ptr [ebp - 0x38] 
0058b40f  mov edx, dword ptr [eax] 
0058b411  lea ecx, [ebp - 0x28] 
0058b414  push ecx 
0058b415  push eax 
0058b416  mov edi, eax 
0058b418  call dword ptr [edx + 0x50] 
0058b41b  test eax, eax 
0058b41d  jge 0x58b42a 
0058b41f  push 0x50 
0058b421  push 0x40dec4 
0058b426  push edi 
0058b427  push eax 
0058b428  call ebx 
0058b42a  mov edx, dword ptr [ebp - 0x28] 
0058b42d  push edx 
0058b42e  call dword ptr [0x5ea518] rtcR8ValFromBstr
0058b434  call dword ptr [0x5ea4cc] __vbaFpI4
0058b43a  mov edi, eax 
0058b43c  mov eax, dword ptr [0x5e0588] 
0058b441  test eax, eax 
0058b443  mov ebx, 3 
0058b448  jne 0x58b45f 
0058b44a  push 0x5e0588 
0058b44f  push 0x4090f8 
0058b454  call dword ptr [0x5ea460] __vbaNew2
0058b45a  mov eax, dword ptr [0x5e0588] 
0058b45f  mov edx, dword ptr [ebp - 0x60] 
0058b462  sub esp, 0x10 
0058b465  mov ecx, esp 
0058b467  mov dword ptr [ecx], edx 
0058b469  mov edx, dword ptr [ebp - 0x5c] 
0058b46c  mov dword ptr [ecx + 4], edx 
0058b46f  mov edx, dword ptr [ebp - 0x58] 
0058b472  mov dword ptr [ecx + 8], edx 
0058b475  mov edx, dword ptr [ebp - 0x54] 
0058b478  mov dword ptr [ecx + 0xc], edx 
0058b47b  mov edx, dword ptr [ebp - 0x70] 
0058b47e  sub esp, 0x10 
0058b481  mov ecx, esp 
0058b483  mov dword ptr [ecx], edx 
0058b485  mov edx, dword ptr [ebp - 0x6c] 
0058b488  mov dword ptr [ecx + 4], edx 
0058b48b  mov edx, dword ptr [ebp - 0x68] 
0058b48e  mov dword ptr [ecx + 8], edx 
0058b491  mov edx, dword ptr [ebp - 0x64] 
0058b494  mov dword ptr [ecx + 0xc], edx 
0058b497  mov edx, dword ptr [ebp - 0x7c] 
0058b49a  sub esp, 0x10 
0058b49d  mov ecx, esp 
0058b49f  mov dword ptr [ecx], ebx 
0058b4a1  mov dword ptr [ecx + 4], edx 
0058b4a4  mov edx, dword ptr [ebp - 0x74] 
0058b4a7  push 3 
0058b4a9  mov dword ptr [ecx + 8], edi 
0058b4ac  push 0x1d 
0058b4ae  mov dword ptr [ecx + 0xc], edx 
0058b4b1  mov ecx, dword ptr [eax] 
0058b4b3  push eax 
0058b4b4  call dword ptr [ecx + 0x34c] 
0058b4ba  push eax 
0058b4bb  lea edx, [ebp - 0x3c] 
0058b4be  push edx 
0058b4bf  call dword ptr [0x5ea358] __vbaObjSet
0058b4c5  push eax 
0058b4c6  call dword ptr [0x5ea2e4] __vbaLateIdCall
0058b4cc  add esp, 0x3c 
0058b4cf  lea ecx, [ebp - 0x28] 
0058b4d2  call dword ptr [0x5ea510] __vbaFreeStr
0058b4d8  lea eax, [ebp - 0x3c] 
0058b4db  push eax 
0058b4dc  lea ecx, [ebp - 0x38] 
0058b4df  push ecx 
0058b4e0  lea edx, [ebp - 0x34] 
0058b4e3  push edx 
0058b4e4  push 3 
0058b4e6  call dword ptr [0x5ea300] __vbaFreeObjList
0058b4ec  add esp, 0x10 
0058b4ef  lea eax, [ebp - 0x60] 
0058b4f2  push eax 
0058b4f3  lea ecx, [ebp - 0x50] 
0058b4f6  push ecx 
0058b4f7  push 2 
0058b4f9  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058b4ff  mov eax, dword ptr [0x5e0588] 
0058b504  add esp, 0xc 
0058b507  test eax, eax 
0058b509  jne 0x58b51b 
0058b50b  push 0x5e0588 
0058b510  push 0x4090f8 
0058b515  call dword ptr [0x5ea460] __vbaNew2
0058b51b  mov edi, dword ptr [0x5e0588] 
0058b521  mov edx, dword ptr [edi] 
0058b523  lea eax, [ebp - 0x50] 
0058b526  push eax 
0058b527  push edi 
0058b528  call dword ptr [edx + 0x754] 
0058b52e  test eax, eax 
0058b530  jge 0x58b548 
0058b532  mov ebx, dword ptr [0x5ea324] 
0058b538  push 0x754 
0058b53d  push 0x40cc9c 
0058b542  push edi 
0058b543  push eax 
0058b544  call ebx 
0058b546  jmp 0x58b54e 
0058b548  mov ebx, dword ptr [0x5ea324] 
0058b54e  lea ecx, [ebp - 0x50] 
0058b551  push ecx 
0058b552  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058b558  mov edx, dword ptr [esi] 
0058b55a  mov dword ptr [ebp - 0x58], eax 
0058b55d  mov eax, 8 
0058b562  push esi 
0058b563  mov dword ptr [ebp - 0x60], eax 
0058b566  mov dword ptr [ebp - 0x68], 0x4102b8 
0058b56d  mov dword ptr [ebp - 0x70], eax 
0058b570  call dword ptr [edx + 0x304] 
0058b576  push eax 
0058b577  lea eax, [ebp - 0x34] 
0058b57a  push eax 
0058b57b  call dword ptr [0x5ea358] __vbaObjSet
0058b581  lea edx, [ebp - 0x38] 
0058b584  push edx 
0058b585  mov edi, eax 
0058b587  mov ecx, dword ptr [edi] 
0058b589  push 1 
0058b58b  push edi 
0058b58c  call dword ptr [ecx + 0x40] 
0058b58f  test eax, eax 
0058b591  jge 0x58b59e 
0058b593  push 0x40 
0058b595  push 0x40dadc 
0058b59a  push edi 
0058b59b  push eax 
0058b59c  call ebx 
0058b59e  mov eax, dword ptr [ebp - 0x38] 
0058b5a1  mov ecx, dword ptr [eax] 
0058b5a3  lea edx, [ebp - 0x28] 
0058b5a6  push edx 
0058b5a7  push eax 
0058b5a8  mov edi, eax 
0058b5aa  call dword ptr [ecx + 0x50] 
0058b5ad  test eax, eax 
0058b5af  jge 0x58b5bc 
0058b5b1  push 0x50 
0058b5b3  push 0x40dec4 
0058b5b8  push edi 
0058b5b9  push eax 
0058b5ba  call ebx 
0058b5bc  mov eax, dword ptr [ebp - 0x28] 
0058b5bf  push eax 
0058b5c0  call dword ptr [0x5ea518] rtcR8ValFromBstr
0058b5c6  call dword ptr [0x5ea4cc] __vbaFpI4
0058b5cc  mov edi, eax 
0058b5ce  mov eax, dword ptr [0x5e0588] 
0058b5d3  test eax, eax 
0058b5d5  mov ebx, 3 
0058b5da  jne 0x58b5f1 
0058b5dc  push 0x5e0588 
0058b5e1  push 0x4090f8 
0058b5e6  call dword ptr [0x5ea460] __vbaNew2
0058b5ec  mov eax, dword ptr [0x5e0588] 
0058b5f1  mov edx, dword ptr [ebp - 0x60] 
0058b5f4  sub esp, 0x10 
0058b5f7  mov ecx, esp 
0058b5f9  mov dword ptr [ecx], edx 
0058b5fb  mov edx, dword ptr [ebp - 0x5c] 
0058b5fe  mov dword ptr [ecx + 4], edx 
0058b601  mov edx, dword ptr [ebp - 0x58] 
0058b604  mov dword ptr [ecx + 8], edx 
0058b607  mov edx, dword ptr [ebp - 0x54] 
0058b60a  mov dword ptr [ecx + 0xc], edx 
0058b60d  mov edx, dword ptr [ebp - 0x70] 
0058b610  sub esp, 0x10 
0058b613  mov ecx, esp 
0058b615  mov dword ptr [ecx], edx 
0058b617  mov edx, dword ptr [ebp - 0x6c] 
0058b61a  mov dword ptr [ecx + 4], edx 
0058b61d  mov edx, dword ptr [ebp - 0x68] 
0058b620  mov dword ptr [ecx + 8], edx 
0058b623  mov edx, dword ptr [ebp - 0x64] 
0058b626  mov dword ptr [ecx + 0xc], edx 
0058b629  mov edx, dword ptr [ebp - 0x7c] 
0058b62c  sub esp, 0x10 
0058b62f  mov ecx, esp 
0058b631  mov dword ptr [ecx], ebx 
0058b633  mov dword ptr [ecx + 4], edx 
0058b636  mov edx, dword ptr [ebp - 0x74] 
0058b639  push 3 
0058b63b  mov dword ptr [ecx + 8], edi 
0058b63e  push 0x1d 
0058b640  mov dword ptr [ecx + 0xc], edx 
0058b643  mov ecx, dword ptr [eax] 
0058b645  push eax 
0058b646  call dword ptr [ecx + 0x34c] 
0058b64c  push eax 
0058b64d  lea edx, [ebp - 0x3c] 
0058b650  push edx 
0058b651  call dword ptr [0x5ea358] __vbaObjSet
0058b657  push eax 
0058b658  call dword ptr [0x5ea2e4] __vbaLateIdCall
0058b65e  add esp, 0x3c 
0058b661  lea ecx, [ebp - 0x28] 
0058b664  call dword ptr [0x5ea510] __vbaFreeStr
0058b66a  lea eax, [ebp - 0x3c] 
0058b66d  push eax 
0058b66e  lea ecx, [ebp - 0x38] 
0058b671  push ecx 
0058b672  lea edx, [ebp - 0x34] 
0058b675  push edx 
0058b676  push 3 
0058b678  call dword ptr [0x5ea300] __vbaFreeObjList
0058b67e  add esp, 0x10 
0058b681  lea eax, [ebp - 0x60] 
0058b684  push eax 
0058b685  lea ecx, [ebp - 0x50] 
0058b688  push ecx 
0058b689  push 2 
0058b68b  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058b691  mov eax, dword ptr [0x5e0588] 
0058b696  add esp, 0xc 
0058b699  test eax, eax 
0058b69b  jne 0x58b6ad 
0058b69d  push 0x5e0588 
0058b6a2  push 0x4090f8 
0058b6a7  call dword ptr [0x5ea460] __vbaNew2
0058b6ad  mov edi, dword ptr [0x5e0588] 
0058b6b3  mov edx, dword ptr [edi] 
0058b6b5  lea eax, [ebp - 0x50] 
0058b6b8  push eax 
0058b6b9  push edi 
0058b6ba  call dword ptr [edx + 0x754] 
0058b6c0  test eax, eax 
0058b6c2  jge 0x58b6da 
0058b6c4  push 0x754 
0058b6c9  push 0x40cc9c 
0058b6ce  push edi 
0058b6cf  mov edi, dword ptr [0x5ea324] 
0058b6d5  push eax 
0058b6d6  call edi 
0058b6d8  jmp 0x58b6e0 
0058b6da  mov edi, dword ptr [0x5ea324] 
0058b6e0  lea ecx, [ebp - 0x50] 
0058b6e3  push ecx 
0058b6e4  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058b6ea  mov edx, dword ptr [esi] 
0058b6ec  mov dword ptr [ebp - 0x58], eax 
0058b6ef  mov eax, 8 
0058b6f4  push esi 
0058b6f5  mov dword ptr [ebp - 0x60], eax 
0058b6f8  mov dword ptr [ebp - 0x68], 0x4102dc 
0058b6ff  mov dword ptr [ebp - 0x70], eax 
0058b702  call dword ptr [edx + 0x304] 
0058b708  mov ebx, dword ptr [0x5ea358] 
0058b70e  push eax 
0058b70f  lea eax, [ebp - 0x34] 
0058b712  push eax 
0058b713  call ebx 
0058b715  lea edx, [ebp - 0x38] 
0058b718  push edx 
0058b719  mov esi, eax 
0058b71b  mov ecx, dword ptr [esi] 
0058b71d  push 2 
0058b71f  push esi 
0058b720  call dword ptr [ecx + 0x40] 
0058b723  test eax, eax 
0058b725  jge 0x58b732 
0058b727  push 0x40 
0058b729  push 0x40dadc 
0058b72e  push esi 
0058b72f  push eax 
0058b730  call edi 
0058b732  mov eax, dword ptr [ebp - 0x38] 
0058b735  mov ecx, dword ptr [eax] 
0058b737  lea edx, [ebp - 0x28] 
0058b73a  push edx 
0058b73b  push eax 
0058b73c  mov esi, eax 
0058b73e  call dword ptr [ecx + 0x50] 
0058b741  test eax, eax 
0058b743  jge 0x58b750 
0058b745  push 0x50 
0058b747  push 0x40dec4 
0058b74c  push esi 
0058b74d  push eax 
0058b74e  call edi 
0058b750  mov eax, dword ptr [ebp - 0x28] 
0058b753  push eax 
0058b754  call dword ptr [0x5ea518] rtcR8ValFromBstr
0058b75a  call dword ptr [0x5ea4cc] __vbaFpI4
0058b760  mov esi, eax 
0058b762  mov eax, dword ptr [0x5e0588] 
0058b767  test eax, eax 
0058b769  mov edi, 3 
0058b76e  jne 0x58b785 
0058b770  push 0x5e0588 
0058b775  push 0x4090f8 
0058b77a  call dword ptr [0x5ea460] __vbaNew2
0058b780  mov eax, dword ptr [0x5e0588] 
0058b785  mov edx, dword ptr [ebp - 0x60] 
0058b788  sub esp, 0x10 
0058b78b  mov ecx, esp 
0058b78d  mov dword ptr [ecx], edx 
0058b78f  mov edx, dword ptr [ebp - 0x5c] 
0058b792  mov dword ptr [ecx + 4], edx 
0058b795  mov edx, dword ptr [ebp - 0x58] 
0058b798  mov dword ptr [ecx + 8], edx 
0058b79b  mov edx, dword ptr [ebp - 0x54] 
0058b79e  mov dword ptr [ecx + 0xc], edx 
0058b7a1  mov edx, dword ptr [ebp - 0x70] 
0058b7a4  sub esp, 0x10 
0058b7a7  mov ecx, esp 
0058b7a9  mov dword ptr [ecx], edx 
0058b7ab  mov edx, dword ptr [ebp - 0x6c] 
0058b7ae  mov dword ptr [ecx + 4], edx 
0058b7b1  mov edx, dword ptr [ebp - 0x68] 
0058b7b4  mov dword ptr [ecx + 8], edx 
0058b7b7  mov edx, dword ptr [ebp - 0x64] 
0058b7ba  mov dword ptr [ecx + 0xc], edx 
0058b7bd  mov edx, dword ptr [ebp - 0x7c] 
0058b7c0  sub esp, 0x10 
0058b7c3  mov ecx, esp 
0058b7c5  mov dword ptr [ecx], edi 
0058b7c7  mov dword ptr [ecx + 4], edx 
0058b7ca  mov edx, dword ptr [ebp - 0x74] 
0058b7cd  push 3 
0058b7cf  mov dword ptr [ecx + 8], esi 
0058b7d2  push 0x1d 
0058b7d4  mov dword ptr [ecx + 0xc], edx 
0058b7d7  mov ecx, dword ptr [eax] 
0058b7d9  push eax 
0058b7da  call dword ptr [ecx + 0x34c] 
0058b7e0  push eax 
0058b7e1  lea edx, [ebp - 0x3c] 
0058b7e4  push edx 
0058b7e5  call ebx 
0058b7e7  push eax 
0058b7e8  call dword ptr [0x5ea2e4] __vbaLateIdCall
0058b7ee  add esp, 0x3c 
0058b7f1  lea ecx, [ebp - 0x28] 
0058b7f4  call dword ptr [0x5ea510] __vbaFreeStr
0058b7fa  lea eax, [ebp - 0x3c] 
0058b7fd  push eax 
0058b7fe  lea ecx, [ebp - 0x38] 
0058b801  push ecx 
0058b802  lea edx, [ebp - 0x34] 
0058b805  push edx 
0058b806  push 3 
0058b808  call dword ptr [0x5ea300] __vbaFreeObjList
0058b80e  add esp, 0x10 
0058b811  lea eax, [ebp - 0x60] 
0058b814  push eax 
0058b815  lea ecx, [ebp - 0x50] 
0058b818  push ecx 
0058b819  push 2 
0058b81b  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058b821  add esp, 0xc 
0058b824  xor ebx, ebx 
0058b826  mov dword ptr [ebp - 4], ebx 
0058b829  wait  
0058b82a  push 0x58b881 
0058b82f  jmp 0x58b877 
0058b831  lea edx, [ebp - 0x30] 
0058b834  push edx 
0058b835  lea eax, [ebp - 0x2c] 
0058b838  push eax 
0058b839  lea ecx, [ebp - 0x28] 
0058b83c  push ecx 
0058b83d  push 3 
0058b83f  call dword ptr [0x5ea484] __vbaFreeStrList
0058b845  add esp, 0x10 
0058b848  lea edx, [ebp - 0x40] 
0058b84b  push edx 
0058b84c  lea eax, [ebp - 0x3c] 
0058b84f  push eax 
0058b850  lea ecx, [ebp - 0x38] 
0058b853  push ecx 
0058b854  lea edx, [ebp - 0x34] 
0058b857  push edx 
0058b858  push 4 
0058b85a  call dword ptr [0x5ea300] __vbaFreeObjList
0058b860  add esp, 0x14 
0058b863  lea eax, [ebp - 0x60] 
0058b866  push eax 
0058b867  lea ecx, [ebp - 0x50] 
0058b86a  push ecx 
0058b86b  push 2 
0058b86d  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058b873  add esp, 0xc 
0058b876  ret  
0058b877  lea ecx, [ebp - 0x24] 
0058b87a  jmp dword ptr [0x5ea2d8] __vbaFreeVar
0058b880  ret  
0058b881  mov eax, dword ptr [ebp + 8] 
0058b884  mov edx, dword ptr [eax] 
0058b886  push eax 
0058b887  call dword ptr [edx + 8] 
0058b88a  mov ecx, dword ptr [ebp - 0x14] 
0058b88d  mov eax, dword ptr [ebp - 4] 
0058b890  pop edi 
0058b891  pop esi 
0058b892  mov dword ptr fs:[0], ecx 
0058b899  pop ebx 
0058b89a  mov esp, ebp 
0058b89c  pop ebp 
0058b89d  ret 8 
0058b8a0  jmp 0x40237c 
0058b8a5  call dword ptr [0x5ea458] __vbaErrorOverflow
0058b8ab  nop  
0058b8ac  nop  
0058b8ad  nop  
0058b8ae  nop  
0058b8af  nop  
