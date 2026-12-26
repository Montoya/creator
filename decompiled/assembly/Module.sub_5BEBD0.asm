005bebd0  push ebp 
005bebd1  mov ebp, esp 
005bebd3  sub esp, 0xc 
005bebd6  push 0x402376 
005bebdb  mov eax, dword ptr fs:[0] 
005bebe1  push eax 
005bebe2  mov dword ptr fs:[0], esp 
005bebe9  sub esp, 0xec 
005bebef  mov eax, dword ptr [ebp + 0xc] 
005bebf2  push ebx 
005bebf3  mov bl, byte ptr [eax] 
005bebf5  push esi 
005bebf6  xor esi, esi 
005bebf8  push edi 
005bebf9  mov edi, dword ptr [0x5ea3fc] 
005bebff  mov ecx, 1 
005bec04  mov dword ptr [ebp - 0xc], esp 
005bec07  mov dword ptr [ebp - 8], 0x401f78 
005bec0e  mov dword ptr [ebp - 0x24], esi 
005bec11  mov dword ptr [ebp - 0x28], esi 
005bec14  mov dword ptr [ebp - 0x2c], esi 
005bec17  mov dword ptr [ebp - 0x30], esi 
005bec1a  mov dword ptr [ebp - 0x34], esi 
005bec1d  mov dword ptr [ebp - 0x38], esi 
005bec20  mov dword ptr [ebp - 0x3c], esi 
005bec23  mov dword ptr [ebp - 0x40], esi 
005bec26  mov dword ptr [ebp - 0x50], esi 
005bec29  mov dword ptr [ebp - 0x60], esi 
005bec2c  call edi 
005bec2e  cmp bl, al 
005bec30  jne 0x5bf6d7 
005bec36  mov eax, dword ptr [0x5e05b0] 
005bec3b  cmp eax, esi 
005bec3d  jne 0x5bec54 
005bec3f  push 0x5e05b0 
005bec44  push 0x40802c 
005bec49  call dword ptr [0x5ea460] __vbaNew2
005bec4f  mov eax, dword ptr [0x5e05b0] 
005bec54  mov ecx, dword ptr [eax] 
005bec56  push eax 
005bec57  call dword ptr [ecx + 0x320] 
005bec5d  mov esi, dword ptr [0x5ea358] 
005bec63  push eax 
005bec64  lea edx, [ebp - 0x38] 
005bec67  push edx 
005bec68  call esi 
005bec6a  lea ecx, [ebp - 0x3c] 
005bec6d  push ecx 
005bec6e  mov edi, eax 
005bec70  mov eax, dword ptr [edi] 
005bec72  push 0 
005bec74  push edi 
005bec75  call dword ptr [eax + 0x40] 
005bec78  test eax, eax 
005bec7a  jge 0x5bec8f 
005bec7c  mov ebx, dword ptr [0x5ea324] 
005bec82  push 0x40 
005bec84  push 0x40dadc 
005bec89  push edi 
005bec8a  push eax 
005bec8b  call ebx 
005bec8d  jmp 0x5bec95 
005bec8f  mov ebx, dword ptr [0x5ea324] 
005bec95  mov eax, dword ptr [0x5e05b0] 
005bec9a  test eax, eax 
005bec9c  mov edx, dword ptr [ebp - 0x3c] 
005bec9f  mov dword ptr [ebp - 0x8c], edx 
005beca5  jne 0x5becbc 
005beca7  push 0x5e05b0 
005becac  push 0x40802c 
005becb1  call dword ptr [0x5ea460] __vbaNew2
005becb7  mov eax, dword ptr [0x5e05b0] 
005becbc  mov ecx, dword ptr [eax] 
005becbe  push 0x40c928 
005becc3  push 0 
005becc5  push 4 
005becc7  push eax 
005becc8  call dword ptr [ecx + 0x36c] 
005becce  push eax 
005beccf  lea edx, [ebp - 0x28] 
005becd2  push edx 
005becd3  call esi 
005becd5  push eax 
005becd6  lea eax, [ebp - 0x50] 
005becd9  push eax 
005becda  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bece0  add esp, 0x10 
005bece3  push eax 
005bece4  call dword ptr [0x5ea3d4] __vbaCastObjVar
005becea  push eax 
005beceb  lea ecx, [ebp - 0x2c] 
005becee  push ecx 
005becef  call esi 
005becf1  mov edi, eax 
005becf3  lea eax, [ebp - 0x30] 
005becf6  push eax 
005becf7  lea ecx, [ebp - 0x60] 
005becfa  push ecx 
005becfb  mov dword ptr [ebp - 0x58], 1 
005bed02  mov dword ptr [ebp - 0x60], 2 
005bed09  mov edx, dword ptr [edi] 
005bed0b  push edi 
005bed0c  call dword ptr [edx + 0x24] 
005bed0f  test eax, eax 
005bed11  jge 0x5bed1e 
005bed13  push 0x24 
005bed15  push 0x40c928 
005bed1a  push edi 
005bed1b  push eax 
005bed1c  call ebx 
005bed1e  mov eax, dword ptr [ebp - 0x30] 
005bed21  mov edx, dword ptr [eax] 
005bed23  lea ecx, [ebp - 0x34] 
005bed26  push ecx 
005bed27  push eax 
005bed28  mov edi, eax 
005bed2a  call dword ptr [edx + 0x34] 
005bed2d  test eax, eax 
005bed2f  jge 0x5bed3c 
005bed31  push 0x34 
005bed33  push 0x40c970 
005bed38  push edi 
005bed39  push eax 
005bed3a  call ebx 
005bed3c  mov eax, dword ptr [ebp - 0x34] 
005bed3f  mov edx, dword ptr [ebp - 0x8c] 
005bed45  push eax 
005bed46  lea eax, [ebp - 0x40] 
005bed49  mov dword ptr [ebp - 0x34], 0 
005bed50  mov edi, dword ptr [edx] 
005bed52  push eax 
005bed53  call esi 
005bed55  mov dword ptr [ebp - 0xf8], edi 
005bed5b  mov edi, dword ptr [ebp - 0x8c] 
005bed61  mov ecx, dword ptr [ebp - 0xf8] 
005bed67  push eax 
005bed68  push edi 
005bed69  call dword ptr [ecx + 0x64] 
005bed6c  test eax, eax 
005bed6e  jge 0x5bed7b 
005bed70  push 0x64 
005bed72  push 0x40d8e0 
005bed77  push edi 
005bed78  push eax 
005bed79  call ebx 
005bed7b  lea edx, [ebp - 0x3c] 
005bed7e  push edx 
005bed7f  lea eax, [ebp - 0x40] 
005bed82  push eax 
005bed83  lea ecx, [ebp - 0x38] 
005bed86  push ecx 
005bed87  lea edx, [ebp - 0x30] 
005bed8a  push edx 
005bed8b  lea eax, [ebp - 0x2c] 
005bed8e  push eax 
005bed8f  lea ecx, [ebp - 0x28] 
005bed92  push ecx 
005bed93  push 6 
005bed95  call dword ptr [0x5ea300] __vbaFreeObjList
005bed9b  add esp, 0x1c 
005bed9e  lea edx, [ebp - 0x60] 
005beda1  push edx 
005beda2  lea eax, [ebp - 0x50] 
005beda5  push eax 
005beda6  push 2 
005beda8  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bedae  mov eax, dword ptr [0x5e05b0] 
005bedb3  add esp, 0xc 
005bedb6  test eax, eax 
005bedb8  jne 0x5bedcf 
005bedba  push 0x5e05b0 
005bedbf  push 0x40802c 
005bedc4  call dword ptr [0x5ea460] __vbaNew2
005bedca  mov eax, dword ptr [0x5e05b0] 
005bedcf  mov ecx, dword ptr [eax] 
005bedd1  push eax 
005bedd2  call dword ptr [ecx + 0x320] 
005bedd8  push eax 
005bedd9  lea edx, [ebp - 0x38] 
005beddc  push edx 
005beddd  call esi 
005beddf  lea ecx, [ebp - 0x3c] 
005bede2  push ecx 
005bede3  mov edi, eax 
005bede5  mov eax, dword ptr [edi] 
005bede7  push 1 
005bede9  push edi 
005bedea  call dword ptr [eax + 0x40] 
005beded  test eax, eax 
005bedef  jge 0x5bedfc 
005bedf1  push 0x40 
005bedf3  push 0x40dadc 
005bedf8  push edi 
005bedf9  push eax 
005bedfa  call ebx 
005bedfc  mov eax, dword ptr [0x5e05b0] 
005bee01  test eax, eax 
005bee03  mov ebx, dword ptr [ebp - 0x3c] 
005bee06  jne 0x5bee1d 
005bee08  push 0x5e05b0 
005bee0d  push 0x40802c 
005bee12  call dword ptr [0x5ea460] __vbaNew2
005bee18  mov eax, dword ptr [0x5e05b0] 
005bee1d  mov edx, dword ptr [eax] 
005bee1f  push 0x40c928 
005bee24  push 0 
005bee26  push 4 
005bee28  push eax 
005bee29  call dword ptr [edx + 0x36c] 
005bee2f  push eax 
005bee30  lea eax, [ebp - 0x28] 
005bee33  push eax 
005bee34  call esi 
005bee36  push eax 
005bee37  lea ecx, [ebp - 0x50] 
005bee3a  push ecx 
005bee3b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bee41  add esp, 0x10 
005bee44  push eax 
005bee45  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bee4b  push eax 
005bee4c  lea edx, [ebp - 0x2c] 
005bee4f  push edx 
005bee50  call esi 
005bee52  mov edi, eax 
005bee54  lea ecx, [ebp - 0x30] 
005bee57  push ecx 
005bee58  mov eax, 2 
005bee5d  lea edx, [ebp - 0x60] 
005bee60  push edx 
005bee61  mov dword ptr [ebp - 0x58], eax 
005bee64  mov dword ptr [ebp - 0x60], eax 
005bee67  mov eax, dword ptr [edi] 
005bee69  push edi 
005bee6a  call dword ptr [eax + 0x24] 
005bee6d  test eax, eax 
005bee6f  jge 0x5bee80 
005bee71  push 0x24 
005bee73  push 0x40c928 
005bee78  push edi 
005bee79  push eax 
005bee7a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bee80  mov eax, dword ptr [ebp - 0x30] 
005bee83  mov ecx, dword ptr [eax] 
005bee85  lea edx, [ebp - 0x34] 
005bee88  push edx 
005bee89  push eax 
005bee8a  mov edi, eax 
005bee8c  call dword ptr [ecx + 0x34] 
005bee8f  test eax, eax 
005bee91  jge 0x5beea2 
005bee93  push 0x34 
005bee95  push 0x40c970 
005bee9a  push edi 
005bee9b  push eax 
005bee9c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005beea2  mov eax, dword ptr [ebp - 0x34] 
005beea5  push eax 
005beea6  lea eax, [ebp - 0x40] 
005beea9  mov dword ptr [ebp - 0x34], 0 
005beeb0  mov edi, dword ptr [ebx] 
005beeb2  push eax 
005beeb3  call esi 
005beeb5  push eax 
005beeb6  push ebx 
005beeb7  call dword ptr [edi + 0x64] 
005beeba  test eax, eax 
005beebc  jge 0x5beecd 
005beebe  push 0x64 
005beec0  push 0x40d8e0 
005beec5  push ebx 
005beec6  push eax 
005beec7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005beecd  lea ecx, [ebp - 0x3c] 
005beed0  push ecx 
005beed1  lea edx, [ebp - 0x40] 
005beed4  push edx 
005beed5  lea eax, [ebp - 0x38] 
005beed8  push eax 
005beed9  lea ecx, [ebp - 0x30] 
005beedc  push ecx 
005beedd  lea edx, [ebp - 0x2c] 
005beee0  push edx 
005beee1  lea eax, [ebp - 0x28] 
005beee4  push eax 
005beee5  push 6 
005beee7  call dword ptr [0x5ea300] __vbaFreeObjList
005beeed  add esp, 0x1c 
005beef0  lea ecx, [ebp - 0x60] 
005beef3  push ecx 
005beef4  lea edx, [ebp - 0x50] 
005beef7  push edx 
005beef8  push 2 
005beefa  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bef00  mov eax, dword ptr [0x5e05b0] 
005bef05  add esp, 0xc 
005bef08  test eax, eax 
005bef0a  jne 0x5bef21 
005bef0c  push 0x5e05b0 
005bef11  push 0x40802c 
005bef16  call dword ptr [0x5ea460] __vbaNew2
005bef1c  mov eax, dword ptr [0x5e05b0] 
005bef21  mov ecx, dword ptr [eax] 
005bef23  push eax 
005bef24  call dword ptr [ecx + 0x320] 
005bef2a  push eax 
005bef2b  lea edx, [ebp - 0x38] 
005bef2e  push edx 
005bef2f  call esi 
005bef31  lea ecx, [ebp - 0x3c] 
005bef34  push ecx 
005bef35  mov edi, eax 
005bef37  mov eax, dword ptr [edi] 
005bef39  push 2 
005bef3b  push edi 
005bef3c  call dword ptr [eax + 0x40] 
005bef3f  test eax, eax 
005bef41  jge 0x5bef52 
005bef43  push 0x40 
005bef45  push 0x40dadc 
005bef4a  push edi 
005bef4b  push eax 
005bef4c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bef52  mov eax, dword ptr [0x5e05b0] 
005bef57  test eax, eax 
005bef59  mov ebx, dword ptr [ebp - 0x3c] 
005bef5c  jne 0x5bef73 
005bef5e  push 0x5e05b0 
005bef63  push 0x40802c 
005bef68  call dword ptr [0x5ea460] __vbaNew2
005bef6e  mov eax, dword ptr [0x5e05b0] 
005bef73  mov edx, dword ptr [eax] 
005bef75  push 0x40c928 
005bef7a  push 0 
005bef7c  push 4 
005bef7e  push eax 
005bef7f  call dword ptr [edx + 0x36c] 
005bef85  push eax 
005bef86  lea eax, [ebp - 0x28] 
005bef89  push eax 
005bef8a  call esi 
005bef8c  push eax 
005bef8d  lea ecx, [ebp - 0x50] 
005bef90  push ecx 
005bef91  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bef97  add esp, 0x10 
005bef9a  push eax 
005bef9b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005befa1  push eax 
005befa2  lea edx, [ebp - 0x2c] 
005befa5  push edx 
005befa6  call esi 
005befa8  lea ecx, [ebp - 0x30] 
005befab  push ecx 
005befac  lea edx, [ebp - 0x60] 
005befaf  mov edi, eax 
005befb1  push edx 
005befb2  mov dword ptr [ebp - 0x58], 3 
005befb9  mov dword ptr [ebp - 0x60], 2 
005befc0  mov eax, dword ptr [edi] 
005befc2  push edi 
005befc3  call dword ptr [eax + 0x24] 
005befc6  test eax, eax 
005befc8  jge 0x5befd9 
005befca  push 0x24 
005befcc  push 0x40c928 
005befd1  push edi 
005befd2  push eax 
005befd3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005befd9  mov eax, dword ptr [ebp - 0x30] 
005befdc  mov ecx, dword ptr [eax] 
005befde  lea edx, [ebp - 0x34] 
005befe1  push edx 
005befe2  push eax 
005befe3  mov edi, eax 
005befe5  call dword ptr [ecx + 0x34] 
005befe8  test eax, eax 
005befea  jge 0x5beffb 
005befec  push 0x34 
005befee  push 0x40c970 
005beff3  push edi 
005beff4  push eax 
005beff5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005beffb  mov eax, dword ptr [ebp - 0x34] 
005beffe  push eax 
005befff  lea eax, [ebp - 0x40] 
005bf002  mov dword ptr [ebp - 0x34], 0 
005bf009  mov edi, dword ptr [ebx] 
005bf00b  push eax 
005bf00c  call esi 
005bf00e  push eax 
005bf00f  push ebx 
005bf010  call dword ptr [edi + 0x64] 
005bf013  test eax, eax 
005bf015  jge 0x5bf026 
005bf017  push 0x64 
005bf019  push 0x40d8e0 
005bf01e  push ebx 
005bf01f  push eax 
005bf020  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf026  lea ecx, [ebp - 0x3c] 
005bf029  push ecx 
005bf02a  lea edx, [ebp - 0x40] 
005bf02d  push edx 
005bf02e  lea eax, [ebp - 0x38] 
005bf031  push eax 
005bf032  lea ecx, [ebp - 0x30] 
005bf035  push ecx 
005bf036  lea edx, [ebp - 0x2c] 
005bf039  push edx 
005bf03a  lea eax, [ebp - 0x28] 
005bf03d  push eax 
005bf03e  push 6 
005bf040  call dword ptr [0x5ea300] __vbaFreeObjList
005bf046  add esp, 0x1c 
005bf049  lea ecx, [ebp - 0x60] 
005bf04c  push ecx 
005bf04d  lea edx, [ebp - 0x50] 
005bf050  push edx 
005bf051  push 2 
005bf053  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bf059  mov eax, dword ptr [0x5e05b0] 
005bf05e  add esp, 0xc 
005bf061  test eax, eax 
005bf063  jne 0x5bf07a 
005bf065  push 0x5e05b0 
005bf06a  push 0x40802c 
005bf06f  call dword ptr [0x5ea460] __vbaNew2
005bf075  mov eax, dword ptr [0x5e05b0] 
005bf07a  mov ecx, dword ptr [eax] 
005bf07c  push eax 
005bf07d  call dword ptr [ecx + 0x320] 
005bf083  push eax 
005bf084  lea edx, [ebp - 0x38] 
005bf087  push edx 
005bf088  call esi 
005bf08a  lea ecx, [ebp - 0x3c] 
005bf08d  push ecx 
005bf08e  mov edi, eax 
005bf090  mov eax, dword ptr [edi] 
005bf092  push 3 
005bf094  push edi 
005bf095  call dword ptr [eax + 0x40] 
005bf098  test eax, eax 
005bf09a  jge 0x5bf0ab 
005bf09c  push 0x40 
005bf09e  push 0x40dadc 
005bf0a3  push edi 
005bf0a4  push eax 
005bf0a5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf0ab  mov eax, dword ptr [0x5e05b0] 
005bf0b0  test eax, eax 
005bf0b2  mov ebx, dword ptr [ebp - 0x3c] 
005bf0b5  jne 0x5bf0cc 
005bf0b7  push 0x5e05b0 
005bf0bc  push 0x40802c 
005bf0c1  call dword ptr [0x5ea460] __vbaNew2
005bf0c7  mov eax, dword ptr [0x5e05b0] 
005bf0cc  mov edx, dword ptr [eax] 
005bf0ce  push 0x40c928 
005bf0d3  push 0 
005bf0d5  push 4 
005bf0d7  push eax 
005bf0d8  call dword ptr [edx + 0x36c] 
005bf0de  push eax 
005bf0df  lea eax, [ebp - 0x28] 
005bf0e2  push eax 
005bf0e3  call esi 
005bf0e5  push eax 
005bf0e6  lea ecx, [ebp - 0x50] 
005bf0e9  push ecx 
005bf0ea  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bf0f0  add esp, 0x10 
005bf0f3  push eax 
005bf0f4  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bf0fa  push eax 
005bf0fb  lea edx, [ebp - 0x2c] 
005bf0fe  push edx 
005bf0ff  call esi 
005bf101  lea ecx, [ebp - 0x30] 
005bf104  push ecx 
005bf105  lea edx, [ebp - 0x60] 
005bf108  mov edi, eax 
005bf10a  push edx 
005bf10b  mov dword ptr [ebp - 0x58], 4 
005bf112  mov dword ptr [ebp - 0x60], 2 
005bf119  mov eax, dword ptr [edi] 
005bf11b  push edi 
005bf11c  call dword ptr [eax + 0x24] 
005bf11f  test eax, eax 
005bf121  jge 0x5bf132 
005bf123  push 0x24 
005bf125  push 0x40c928 
005bf12a  push edi 
005bf12b  push eax 
005bf12c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf132  mov eax, dword ptr [ebp - 0x30] 
005bf135  mov ecx, dword ptr [eax] 
005bf137  lea edx, [ebp - 0x34] 
005bf13a  push edx 
005bf13b  push eax 
005bf13c  mov edi, eax 
005bf13e  call dword ptr [ecx + 0x34] 
005bf141  test eax, eax 
005bf143  jge 0x5bf154 
005bf145  push 0x34 
005bf147  push 0x40c970 
005bf14c  push edi 
005bf14d  push eax 
005bf14e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf154  mov eax, dword ptr [ebp - 0x34] 
005bf157  push eax 
005bf158  lea eax, [ebp - 0x40] 
005bf15b  mov dword ptr [ebp - 0x34], 0 
005bf162  mov edi, dword ptr [ebx] 
005bf164  push eax 
005bf165  call esi 
005bf167  push eax 
005bf168  push ebx 
005bf169  call dword ptr [edi + 0x64] 
005bf16c  test eax, eax 
005bf16e  jge 0x5bf17f 
005bf170  push 0x64 
005bf172  push 0x40d8e0 
005bf177  push ebx 
005bf178  push eax 
005bf179  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf17f  lea ecx, [ebp - 0x3c] 
005bf182  push ecx 
005bf183  lea edx, [ebp - 0x40] 
005bf186  push edx 
005bf187  lea eax, [ebp - 0x38] 
005bf18a  push eax 
005bf18b  lea ecx, [ebp - 0x30] 
005bf18e  push ecx 
005bf18f  lea edx, [ebp - 0x2c] 
005bf192  push edx 
005bf193  lea eax, [ebp - 0x28] 
005bf196  push eax 
005bf197  push 6 
005bf199  call dword ptr [0x5ea300] __vbaFreeObjList
005bf19f  add esp, 0x1c 
005bf1a2  lea ecx, [ebp - 0x60] 
005bf1a5  push ecx 
005bf1a6  lea edx, [ebp - 0x50] 
005bf1a9  push edx 
005bf1aa  push 2 
005bf1ac  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bf1b2  mov eax, dword ptr [0x5e0730] 
005bf1b7  add esp, 0xc 
005bf1ba  push eax 
005bf1bb  push 0x4108c4 
005bf1c0  call dword ptr [0x5ea3bc] __vbaStrCmp
005bf1c6  test eax, eax 
005bf1c8  jne 0x5bf327 
005bf1ce  mov eax, dword ptr [0x5e05b0] 
005bf1d3  test eax, eax 
005bf1d5  jne 0x5bf1ec 
005bf1d7  push 0x5e05b0 
005bf1dc  push 0x40802c 
005bf1e1  call dword ptr [0x5ea460] __vbaNew2
005bf1e7  mov eax, dword ptr [0x5e05b0] 
005bf1ec  mov ecx, dword ptr [eax] 
005bf1ee  push eax 
005bf1ef  call dword ptr [ecx + 0x320] 
005bf1f5  push eax 
005bf1f6  lea edx, [ebp - 0x38] 
005bf1f9  push edx 
005bf1fa  call esi 
005bf1fc  lea ecx, [ebp - 0x3c] 
005bf1ff  push ecx 
005bf200  mov edi, eax 
005bf202  mov eax, dword ptr [edi] 
005bf204  push 0 
005bf206  push edi 
005bf207  call dword ptr [eax + 0x40] 
005bf20a  test eax, eax 
005bf20c  jge 0x5bf21d 
005bf20e  push 0x40 
005bf210  push 0x40dadc 
005bf215  push edi 
005bf216  push eax 
005bf217  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf21d  mov eax, dword ptr [0x5e05b0] 
005bf222  test eax, eax 
005bf224  mov ebx, dword ptr [ebp - 0x3c] 
005bf227  jne 0x5bf23e 
005bf229  push 0x5e05b0 
005bf22e  push 0x40802c 
005bf233  call dword ptr [0x5ea460] __vbaNew2
005bf239  mov eax, dword ptr [0x5e05b0] 
005bf23e  mov edx, dword ptr [eax] 
005bf240  push 0x40c928 
005bf245  push 0 
005bf247  push 4 
005bf249  push eax 
005bf24a  call dword ptr [edx + 0x36c] 
005bf250  push eax 
005bf251  lea eax, [ebp - 0x28] 
005bf254  push eax 
005bf255  call esi 
005bf257  push eax 
005bf258  lea ecx, [ebp - 0x50] 
005bf25b  push ecx 
005bf25c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bf262  add esp, 0x10 
005bf265  push eax 
005bf266  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bf26c  push eax 
005bf26d  lea edx, [ebp - 0x2c] 
005bf270  push edx 
005bf271  call esi 
005bf273  lea ecx, [ebp - 0x30] 
005bf276  push ecx 
005bf277  lea edx, [ebp - 0x60] 
005bf27a  mov edi, eax 
005bf27c  push edx 
005bf27d  mov dword ptr [ebp - 0x58], 5 
005bf284  mov dword ptr [ebp - 0x60], 2 
005bf28b  mov eax, dword ptr [edi] 
005bf28d  push edi 
005bf28e  call dword ptr [eax + 0x24] 
005bf291  test eax, eax 
005bf293  jge 0x5bf2a4 
005bf295  push 0x24 
005bf297  push 0x40c928 
005bf29c  push edi 
005bf29d  push eax 
005bf29e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf2a4  mov eax, dword ptr [ebp - 0x30] 
005bf2a7  mov ecx, dword ptr [eax] 
005bf2a9  lea edx, [ebp - 0x34] 
005bf2ac  push edx 
005bf2ad  push eax 
005bf2ae  mov edi, eax 
005bf2b0  call dword ptr [ecx + 0x34] 
005bf2b3  test eax, eax 
005bf2b5  jge 0x5bf2c6 
005bf2b7  push 0x34 
005bf2b9  push 0x40c970 
005bf2be  push edi 
005bf2bf  push eax 
005bf2c0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf2c6  mov eax, dword ptr [ebp - 0x34] 
005bf2c9  push eax 
005bf2ca  lea eax, [ebp - 0x40] 
005bf2cd  mov dword ptr [ebp - 0x34], 0 
005bf2d4  mov edi, dword ptr [ebx] 
005bf2d6  push eax 
005bf2d7  call esi 
005bf2d9  push eax 
005bf2da  push ebx 
005bf2db  call dword ptr [edi + 0x64] 
005bf2de  test eax, eax 
005bf2e0  jge 0x5bf2f1 
005bf2e2  push 0x64 
005bf2e4  push 0x40d8e0 
005bf2e9  push ebx 
005bf2ea  push eax 
005bf2eb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf2f1  lea ecx, [ebp - 0x3c] 
005bf2f4  push ecx 
005bf2f5  lea edx, [ebp - 0x40] 
005bf2f8  push edx 
005bf2f9  lea eax, [ebp - 0x38] 
005bf2fc  push eax 
005bf2fd  lea ecx, [ebp - 0x30] 
005bf300  push ecx 
005bf301  lea edx, [ebp - 0x2c] 
005bf304  push edx 
005bf305  lea eax, [ebp - 0x28] 
005bf308  push eax 
005bf309  push 6 
005bf30b  call dword ptr [0x5ea300] __vbaFreeObjList
005bf311  add esp, 0x1c 
005bf314  lea ecx, [ebp - 0x60] 
005bf317  push ecx 
005bf318  lea edx, [ebp - 0x50] 
005bf31b  push edx 
005bf31c  push 2 
005bf31e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bf324  add esp, 0xc 
005bf327  mov eax, dword ptr [0x5e0730] 
005bf32c  push eax 
005bf32d  push 0x4120d4 
005bf332  call dword ptr [0x5ea3bc] __vbaStrCmp
005bf338  test eax, eax 
005bf33a  jne 0x5bf499 
005bf340  mov eax, dword ptr [0x5e05b0] 
005bf345  test eax, eax 
005bf347  jne 0x5bf35e 
005bf349  push 0x5e05b0 
005bf34e  push 0x40802c 
005bf353  call dword ptr [0x5ea460] __vbaNew2
005bf359  mov eax, dword ptr [0x5e05b0] 
005bf35e  mov ecx, dword ptr [eax] 
005bf360  push eax 
005bf361  call dword ptr [ecx + 0x320] 
005bf367  push eax 
005bf368  lea edx, [ebp - 0x38] 
005bf36b  push edx 
005bf36c  call esi 
005bf36e  lea ecx, [ebp - 0x3c] 
005bf371  push ecx 
005bf372  mov edi, eax 
005bf374  mov eax, dword ptr [edi] 
005bf376  push 1 
005bf378  push edi 
005bf379  call dword ptr [eax + 0x40] 
005bf37c  test eax, eax 
005bf37e  jge 0x5bf38f 
005bf380  push 0x40 
005bf382  push 0x40dadc 
005bf387  push edi 
005bf388  push eax 
005bf389  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf38f  mov eax, dword ptr [0x5e05b0] 
005bf394  test eax, eax 
005bf396  mov ebx, dword ptr [ebp - 0x3c] 
005bf399  jne 0x5bf3b0 
005bf39b  push 0x5e05b0 
005bf3a0  push 0x40802c 
005bf3a5  call dword ptr [0x5ea460] __vbaNew2
005bf3ab  mov eax, dword ptr [0x5e05b0] 
005bf3b0  mov edx, dword ptr [eax] 
005bf3b2  push 0x40c928 
005bf3b7  push 0 
005bf3b9  push 4 
005bf3bb  push eax 
005bf3bc  call dword ptr [edx + 0x36c] 
005bf3c2  push eax 
005bf3c3  lea eax, [ebp - 0x28] 
005bf3c6  push eax 
005bf3c7  call esi 
005bf3c9  push eax 
005bf3ca  lea ecx, [ebp - 0x50] 
005bf3cd  push ecx 
005bf3ce  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bf3d4  add esp, 0x10 
005bf3d7  push eax 
005bf3d8  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bf3de  push eax 
005bf3df  lea edx, [ebp - 0x2c] 
005bf3e2  push edx 
005bf3e3  call esi 
005bf3e5  lea ecx, [ebp - 0x30] 
005bf3e8  push ecx 
005bf3e9  lea edx, [ebp - 0x60] 
005bf3ec  mov edi, eax 
005bf3ee  push edx 
005bf3ef  mov dword ptr [ebp - 0x58], 6 
005bf3f6  mov dword ptr [ebp - 0x60], 2 
005bf3fd  mov eax, dword ptr [edi] 
005bf3ff  push edi 
005bf400  call dword ptr [eax + 0x24] 
005bf403  test eax, eax 
005bf405  jge 0x5bf416 
005bf407  push 0x24 
005bf409  push 0x40c928 
005bf40e  push edi 
005bf40f  push eax 
005bf410  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf416  mov eax, dword ptr [ebp - 0x30] 
005bf419  mov ecx, dword ptr [eax] 
005bf41b  lea edx, [ebp - 0x34] 
005bf41e  push edx 
005bf41f  push eax 
005bf420  mov edi, eax 
005bf422  call dword ptr [ecx + 0x34] 
005bf425  test eax, eax 
005bf427  jge 0x5bf438 
005bf429  push 0x34 
005bf42b  push 0x40c970 
005bf430  push edi 
005bf431  push eax 
005bf432  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf438  mov eax, dword ptr [ebp - 0x34] 
005bf43b  push eax 
005bf43c  lea eax, [ebp - 0x40] 
005bf43f  mov dword ptr [ebp - 0x34], 0 
005bf446  mov edi, dword ptr [ebx] 
005bf448  push eax 
005bf449  call esi 
005bf44b  push eax 
005bf44c  push ebx 
005bf44d  call dword ptr [edi + 0x64] 
005bf450  test eax, eax 
005bf452  jge 0x5bf463 
005bf454  push 0x64 
005bf456  push 0x40d8e0 
005bf45b  push ebx 
005bf45c  push eax 
005bf45d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf463  lea ecx, [ebp - 0x3c] 
005bf466  push ecx 
005bf467  lea edx, [ebp - 0x40] 
005bf46a  push edx 
005bf46b  lea eax, [ebp - 0x38] 
005bf46e  push eax 
005bf46f  lea ecx, [ebp - 0x30] 
005bf472  push ecx 
005bf473  lea edx, [ebp - 0x2c] 
005bf476  push edx 
005bf477  lea eax, [ebp - 0x28] 
005bf47a  push eax 
005bf47b  push 6 
005bf47d  call dword ptr [0x5ea300] __vbaFreeObjList
005bf483  add esp, 0x1c 
005bf486  lea ecx, [ebp - 0x60] 
005bf489  push ecx 
005bf48a  lea edx, [ebp - 0x50] 
005bf48d  push edx 
005bf48e  push 2 
005bf490  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bf496  add esp, 0xc 
005bf499  mov eax, dword ptr [0x5e0730] 
005bf49e  push eax 
005bf49f  push 0x412348 
005bf4a4  call dword ptr [0x5ea3bc] __vbaStrCmp
005bf4aa  test eax, eax 
005bf4ac  jne 0x5bf60b 
005bf4b2  mov eax, dword ptr [0x5e05b0] 
005bf4b7  test eax, eax 
005bf4b9  jne 0x5bf4d0 
005bf4bb  push 0x5e05b0 
005bf4c0  push 0x40802c 
005bf4c5  call dword ptr [0x5ea460] __vbaNew2
005bf4cb  mov eax, dword ptr [0x5e05b0] 
005bf4d0  mov ecx, dword ptr [eax] 
005bf4d2  push eax 
005bf4d3  call dword ptr [ecx + 0x320] 
005bf4d9  push eax 
005bf4da  lea edx, [ebp - 0x38] 
005bf4dd  push edx 
005bf4de  call esi 
005bf4e0  lea ecx, [ebp - 0x3c] 
005bf4e3  push ecx 
005bf4e4  mov edi, eax 
005bf4e6  mov eax, dword ptr [edi] 
005bf4e8  push 2 
005bf4ea  push edi 
005bf4eb  call dword ptr [eax + 0x40] 
005bf4ee  test eax, eax 
005bf4f0  jge 0x5bf501 
005bf4f2  push 0x40 
005bf4f4  push 0x40dadc 
005bf4f9  push edi 
005bf4fa  push eax 
005bf4fb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf501  mov eax, dword ptr [0x5e05b0] 
005bf506  test eax, eax 
005bf508  mov ebx, dword ptr [ebp - 0x3c] 
005bf50b  jne 0x5bf522 
005bf50d  push 0x5e05b0 
005bf512  push 0x40802c 
005bf517  call dword ptr [0x5ea460] __vbaNew2
005bf51d  mov eax, dword ptr [0x5e05b0] 
005bf522  mov edx, dword ptr [eax] 
005bf524  push 0x40c928 
005bf529  push 0 
005bf52b  push 4 
005bf52d  push eax 
005bf52e  call dword ptr [edx + 0x36c] 
005bf534  push eax 
005bf535  lea eax, [ebp - 0x28] 
005bf538  push eax 
005bf539  call esi 
005bf53b  push eax 
005bf53c  lea ecx, [ebp - 0x50] 
005bf53f  push ecx 
005bf540  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bf546  add esp, 0x10 
005bf549  push eax 
005bf54a  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bf550  push eax 
005bf551  lea edx, [ebp - 0x2c] 
005bf554  push edx 
005bf555  call esi 
005bf557  lea ecx, [ebp - 0x30] 
005bf55a  push ecx 
005bf55b  lea edx, [ebp - 0x60] 
005bf55e  mov edi, eax 
005bf560  push edx 
005bf561  mov dword ptr [ebp - 0x58], 7 
005bf568  mov dword ptr [ebp - 0x60], 2 
005bf56f  mov eax, dword ptr [edi] 
005bf571  push edi 
005bf572  call dword ptr [eax + 0x24] 
005bf575  test eax, eax 
005bf577  jge 0x5bf588 
005bf579  push 0x24 
005bf57b  push 0x40c928 
005bf580  push edi 
005bf581  push eax 
005bf582  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf588  mov eax, dword ptr [ebp - 0x30] 
005bf58b  mov ecx, dword ptr [eax] 
005bf58d  lea edx, [ebp - 0x34] 
005bf590  push edx 
005bf591  push eax 
005bf592  mov edi, eax 
005bf594  call dword ptr [ecx + 0x34] 
005bf597  test eax, eax 
005bf599  jge 0x5bf5aa 
005bf59b  push 0x34 
005bf59d  push 0x40c970 
005bf5a2  push edi 
005bf5a3  push eax 
005bf5a4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf5aa  mov eax, dword ptr [ebp - 0x34] 
005bf5ad  push eax 
005bf5ae  lea eax, [ebp - 0x40] 
005bf5b1  mov dword ptr [ebp - 0x34], 0 
005bf5b8  mov edi, dword ptr [ebx] 
005bf5ba  push eax 
005bf5bb  call esi 
005bf5bd  push eax 
005bf5be  push ebx 
005bf5bf  call dword ptr [edi + 0x64] 
005bf5c2  test eax, eax 
005bf5c4  jge 0x5bf5d5 
005bf5c6  push 0x64 
005bf5c8  push 0x40d8e0 
005bf5cd  push ebx 
005bf5ce  push eax 
005bf5cf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf5d5  lea ecx, [ebp - 0x3c] 
005bf5d8  push ecx 
005bf5d9  lea edx, [ebp - 0x40] 
005bf5dc  push edx 
005bf5dd  lea eax, [ebp - 0x38] 
005bf5e0  push eax 
005bf5e1  lea ecx, [ebp - 0x30] 
005bf5e4  push ecx 
005bf5e5  lea edx, [ebp - 0x2c] 
005bf5e8  push edx 
005bf5e9  lea eax, [ebp - 0x28] 
005bf5ec  push eax 
005bf5ed  push 6 
005bf5ef  call dword ptr [0x5ea300] __vbaFreeObjList
005bf5f5  add esp, 0x1c 
005bf5f8  lea ecx, [ebp - 0x60] 
005bf5fb  push ecx 
005bf5fc  lea edx, [ebp - 0x50] 
005bf5ff  push edx 
005bf600  push 2 
005bf602  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bf608  add esp, 0xc 
005bf60b  mov eax, dword ptr [0x5e0730] 
005bf610  push eax 
005bf611  push 0x412304 
005bf616  call dword ptr [0x5ea3bc] __vbaStrCmp
005bf61c  test eax, eax 
005bf61e  jne 0x5c0a69 
005bf624  mov eax, dword ptr [0x5e05b0] 
005bf629  test eax, eax 
005bf62b  jne 0x5bf642 
005bf62d  push 0x5e05b0 
005bf632  push 0x40802c 
005bf637  call dword ptr [0x5ea460] __vbaNew2
005bf63d  mov eax, dword ptr [0x5e05b0] 
005bf642  mov ecx, dword ptr [eax] 
005bf644  push eax 
005bf645  call dword ptr [ecx + 0x320] 
005bf64b  push eax 
005bf64c  lea edx, [ebp - 0x38] 
005bf64f  push edx 
005bf650  call esi 
005bf652  lea ecx, [ebp - 0x3c] 
005bf655  push ecx 
005bf656  mov edi, eax 
005bf658  mov eax, dword ptr [edi] 
005bf65a  push 3 
005bf65c  push edi 
005bf65d  call dword ptr [eax + 0x40] 
005bf660  test eax, eax 
005bf662  jge 0x5bf673 
005bf664  push 0x40 
005bf666  push 0x40dadc 
005bf66b  push edi 
005bf66c  push eax 
005bf66d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf673  mov eax, dword ptr [0x5e05b0] 
005bf678  test eax, eax 
005bf67a  mov ebx, dword ptr [ebp - 0x3c] 
005bf67d  jne 0x5bf694 
005bf67f  push 0x5e05b0 
005bf684  push 0x40802c 
005bf689  call dword ptr [0x5ea460] __vbaNew2
005bf68f  mov eax, dword ptr [0x5e05b0] 
005bf694  mov edx, dword ptr [eax] 
005bf696  push 0x40c928 
005bf69b  push 0 
005bf69d  push 4 
005bf69f  push eax 
005bf6a0  call dword ptr [edx + 0x36c] 
005bf6a6  push eax 
005bf6a7  lea eax, [ebp - 0x28] 
005bf6aa  push eax 
005bf6ab  call esi 
005bf6ad  push eax 
005bf6ae  lea ecx, [ebp - 0x50] 
005bf6b1  push ecx 
005bf6b2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bf6b8  add esp, 0x10 
005bf6bb  push eax 
005bf6bc  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bf6c2  push eax 
005bf6c3  lea edx, [ebp - 0x2c] 
005bf6c6  push edx 
005bf6c7  call esi 
005bf6c9  mov edi, eax 
005bf6cb  mov dword ptr [ebp - 0x58], 8 
005bf6d2  jmp 0x5c0185 
005bf6d7  mov ecx, 2 
005bf6dc  call edi 
005bf6de  cmp bl, al 
005bf6e0  jne 0x5c01f4 
005bf6e6  mov eax, dword ptr [0x5e05b0] 
005bf6eb  cmp eax, esi 
005bf6ed  jne 0x5bf704 
005bf6ef  push 0x5e05b0 
005bf6f4  push 0x40802c 
005bf6f9  call dword ptr [0x5ea460] __vbaNew2
005bf6ff  mov eax, dword ptr [0x5e05b0] 
005bf704  mov ecx, dword ptr [eax] 
005bf706  push eax 
005bf707  call dword ptr [ecx + 0x320] 
005bf70d  mov esi, dword ptr [0x5ea358] 
005bf713  push eax 
005bf714  lea edx, [ebp - 0x38] 
005bf717  push edx 
005bf718  call esi 
005bf71a  lea ecx, [ebp - 0x3c] 
005bf71d  push ecx 
005bf71e  mov edi, eax 
005bf720  mov eax, dword ptr [edi] 
005bf722  push 0 
005bf724  push edi 
005bf725  call dword ptr [eax + 0x40] 
005bf728  test eax, eax 
005bf72a  jge 0x5bf73f 
005bf72c  mov ebx, dword ptr [0x5ea324] 
005bf732  push 0x40 
005bf734  push 0x40dadc 
005bf739  push edi 
005bf73a  push eax 
005bf73b  call ebx 
005bf73d  jmp 0x5bf745 
005bf73f  mov ebx, dword ptr [0x5ea324] 
005bf745  mov eax, dword ptr [0x5e05b0] 
005bf74a  test eax, eax 
005bf74c  mov edx, dword ptr [ebp - 0x3c] 
005bf74f  mov dword ptr [ebp - 0x8c], edx 
005bf755  jne 0x5bf76c 
005bf757  push 0x5e05b0 
005bf75c  push 0x40802c 
005bf761  call dword ptr [0x5ea460] __vbaNew2
005bf767  mov eax, dword ptr [0x5e05b0] 
005bf76c  mov ecx, dword ptr [eax] 
005bf76e  push 0x40c928 
005bf773  push 0 
005bf775  push 4 
005bf777  push eax 
005bf778  call dword ptr [ecx + 0x36c] 
005bf77e  push eax 
005bf77f  lea edx, [ebp - 0x28] 
005bf782  push edx 
005bf783  call esi 
005bf785  push eax 
005bf786  lea eax, [ebp - 0x50] 
005bf789  push eax 
005bf78a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bf790  add esp, 0x10 
005bf793  push eax 
005bf794  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bf79a  push eax 
005bf79b  lea ecx, [ebp - 0x2c] 
005bf79e  push ecx 
005bf79f  call esi 
005bf7a1  mov edi, eax 
005bf7a3  lea eax, [ebp - 0x30] 
005bf7a6  push eax 
005bf7a7  lea ecx, [ebp - 0x60] 
005bf7aa  push ecx 
005bf7ab  mov dword ptr [ebp - 0x58], 9 
005bf7b2  mov dword ptr [ebp - 0x60], 2 
005bf7b9  mov edx, dword ptr [edi] 
005bf7bb  push edi 
005bf7bc  call dword ptr [edx + 0x24] 
005bf7bf  test eax, eax 
005bf7c1  jge 0x5bf7ce 
005bf7c3  push 0x24 
005bf7c5  push 0x40c928 
005bf7ca  push edi 
005bf7cb  push eax 
005bf7cc  call ebx 
005bf7ce  mov eax, dword ptr [ebp - 0x30] 
005bf7d1  mov edx, dword ptr [eax] 
005bf7d3  lea ecx, [ebp - 0x34] 
005bf7d6  push ecx 
005bf7d7  push eax 
005bf7d8  mov edi, eax 
005bf7da  call dword ptr [edx + 0x34] 
005bf7dd  test eax, eax 
005bf7df  jge 0x5bf7ec 
005bf7e1  push 0x34 
005bf7e3  push 0x40c970 
005bf7e8  push edi 
005bf7e9  push eax 
005bf7ea  call ebx 
005bf7ec  mov eax, dword ptr [ebp - 0x34] 
005bf7ef  mov edx, dword ptr [ebp - 0x8c] 
005bf7f5  push eax 
005bf7f6  lea eax, [ebp - 0x40] 
005bf7f9  mov dword ptr [ebp - 0x34], 0 
005bf800  mov edi, dword ptr [edx] 
005bf802  push eax 
005bf803  call esi 
005bf805  mov dword ptr [ebp - 0xfc], edi 
005bf80b  mov edi, dword ptr [ebp - 0x8c] 
005bf811  mov ecx, dword ptr [ebp - 0xfc] 
005bf817  push eax 
005bf818  push edi 
005bf819  call dword ptr [ecx + 0x64] 
005bf81c  test eax, eax 
005bf81e  jge 0x5bf82b 
005bf820  push 0x64 
005bf822  push 0x40d8e0 
005bf827  push edi 
005bf828  push eax 
005bf829  call ebx 
005bf82b  lea edx, [ebp - 0x3c] 
005bf82e  push edx 
005bf82f  lea eax, [ebp - 0x40] 
005bf832  push eax 
005bf833  lea ecx, [ebp - 0x38] 
005bf836  push ecx 
005bf837  lea edx, [ebp - 0x30] 
005bf83a  push edx 
005bf83b  lea eax, [ebp - 0x2c] 
005bf83e  push eax 
005bf83f  lea ecx, [ebp - 0x28] 
005bf842  push ecx 
005bf843  push 6 
005bf845  call dword ptr [0x5ea300] __vbaFreeObjList
005bf84b  add esp, 0x1c 
005bf84e  lea edx, [ebp - 0x60] 
005bf851  push edx 
005bf852  lea eax, [ebp - 0x50] 
005bf855  push eax 
005bf856  push 2 
005bf858  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bf85e  mov eax, dword ptr [0x5e05b0] 
005bf863  add esp, 0xc 
005bf866  test eax, eax 
005bf868  jne 0x5bf87f 
005bf86a  push 0x5e05b0 
005bf86f  push 0x40802c 
005bf874  call dword ptr [0x5ea460] __vbaNew2
005bf87a  mov eax, dword ptr [0x5e05b0] 
005bf87f  mov ecx, dword ptr [eax] 
005bf881  push eax 
005bf882  call dword ptr [ecx + 0x320] 
005bf888  push eax 
005bf889  lea edx, [ebp - 0x38] 
005bf88c  push edx 
005bf88d  call esi 
005bf88f  lea ecx, [ebp - 0x3c] 
005bf892  push ecx 
005bf893  mov edi, eax 
005bf895  mov eax, dword ptr [edi] 
005bf897  push 1 
005bf899  push edi 
005bf89a  call dword ptr [eax + 0x40] 
005bf89d  test eax, eax 
005bf89f  jge 0x5bf8ac 
005bf8a1  push 0x40 
005bf8a3  push 0x40dadc 
005bf8a8  push edi 
005bf8a9  push eax 
005bf8aa  call ebx 
005bf8ac  mov eax, dword ptr [0x5e05b0] 
005bf8b1  test eax, eax 
005bf8b3  mov ebx, dword ptr [ebp - 0x3c] 
005bf8b6  jne 0x5bf8cd 
005bf8b8  push 0x5e05b0 
005bf8bd  push 0x40802c 
005bf8c2  call dword ptr [0x5ea460] __vbaNew2
005bf8c8  mov eax, dword ptr [0x5e05b0] 
005bf8cd  mov edx, dword ptr [eax] 
005bf8cf  push 0x40c928 
005bf8d4  push 0 
005bf8d6  push 4 
005bf8d8  push eax 
005bf8d9  call dword ptr [edx + 0x36c] 
005bf8df  push eax 
005bf8e0  lea eax, [ebp - 0x28] 
005bf8e3  push eax 
005bf8e4  call esi 
005bf8e6  push eax 
005bf8e7  lea ecx, [ebp - 0x50] 
005bf8ea  push ecx 
005bf8eb  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bf8f1  add esp, 0x10 
005bf8f4  push eax 
005bf8f5  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bf8fb  push eax 
005bf8fc  lea edx, [ebp - 0x2c] 
005bf8ff  push edx 
005bf900  call esi 
005bf902  lea ecx, [ebp - 0x30] 
005bf905  push ecx 
005bf906  lea edx, [ebp - 0x60] 
005bf909  mov edi, eax 
005bf90b  push edx 
005bf90c  mov dword ptr [ebp - 0x58], 0xa 
005bf913  mov dword ptr [ebp - 0x60], 2 
005bf91a  mov eax, dword ptr [edi] 
005bf91c  push edi 
005bf91d  call dword ptr [eax + 0x24] 
005bf920  test eax, eax 
005bf922  jge 0x5bf933 
005bf924  push 0x24 
005bf926  push 0x40c928 
005bf92b  push edi 
005bf92c  push eax 
005bf92d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf933  mov eax, dword ptr [ebp - 0x30] 
005bf936  mov ecx, dword ptr [eax] 
005bf938  lea edx, [ebp - 0x34] 
005bf93b  push edx 
005bf93c  push eax 
005bf93d  mov edi, eax 
005bf93f  call dword ptr [ecx + 0x34] 
005bf942  test eax, eax 
005bf944  jge 0x5bf955 
005bf946  push 0x34 
005bf948  push 0x40c970 
005bf94d  push edi 
005bf94e  push eax 
005bf94f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf955  mov eax, dword ptr [ebp - 0x34] 
005bf958  push eax 
005bf959  lea eax, [ebp - 0x40] 
005bf95c  mov dword ptr [ebp - 0x34], 0 
005bf963  mov edi, dword ptr [ebx] 
005bf965  push eax 
005bf966  call esi 
005bf968  push eax 
005bf969  push ebx 
005bf96a  call dword ptr [edi + 0x64] 
005bf96d  test eax, eax 
005bf96f  jge 0x5bf980 
005bf971  push 0x64 
005bf973  push 0x40d8e0 
005bf978  push ebx 
005bf979  push eax 
005bf97a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bf980  lea ecx, [ebp - 0x3c] 
005bf983  push ecx 
005bf984  lea edx, [ebp - 0x40] 
005bf987  push edx 
005bf988  lea eax, [ebp - 0x38] 
005bf98b  push eax 
005bf98c  lea ecx, [ebp - 0x30] 
005bf98f  push ecx 
005bf990  lea edx, [ebp - 0x2c] 
005bf993  push edx 
005bf994  lea eax, [ebp - 0x28] 
005bf997  push eax 
005bf998  push 6 
005bf99a  call dword ptr [0x5ea300] __vbaFreeObjList
005bf9a0  add esp, 0x1c 
005bf9a3  lea ecx, [ebp - 0x60] 
005bf9a6  push ecx 
005bf9a7  lea edx, [ebp - 0x50] 
005bf9aa  push edx 
005bf9ab  push 2 
005bf9ad  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bf9b3  mov eax, dword ptr [0x5e05b0] 
005bf9b8  add esp, 0xc 
005bf9bb  test eax, eax 
005bf9bd  jne 0x5bf9d4 
005bf9bf  push 0x5e05b0 
005bf9c4  push 0x40802c 
005bf9c9  call dword ptr [0x5ea460] __vbaNew2
005bf9cf  mov eax, dword ptr [0x5e05b0] 
005bf9d4  mov ecx, dword ptr [eax] 
005bf9d6  push eax 
005bf9d7  call dword ptr [ecx + 0x320] 
005bf9dd  push eax 
005bf9de  lea edx, [ebp - 0x38] 
005bf9e1  push edx 
005bf9e2  call esi 
005bf9e4  lea ecx, [ebp - 0x3c] 
005bf9e7  push ecx 
005bf9e8  mov edi, eax 
005bf9ea  mov eax, dword ptr [edi] 
005bf9ec  push 2 
005bf9ee  push edi 
005bf9ef  call dword ptr [eax + 0x40] 
005bf9f2  test eax, eax 
005bf9f4  jge 0x5bfa05 
005bf9f6  push 0x40 
005bf9f8  push 0x40dadc 
005bf9fd  push edi 
005bf9fe  push eax 
005bf9ff  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfa05  mov eax, dword ptr [0x5e05b0] 
005bfa0a  test eax, eax 
005bfa0c  mov ebx, dword ptr [ebp - 0x3c] 
005bfa0f  jne 0x5bfa26 
005bfa11  push 0x5e05b0 
005bfa16  push 0x40802c 
005bfa1b  call dword ptr [0x5ea460] __vbaNew2
005bfa21  mov eax, dword ptr [0x5e05b0] 
005bfa26  mov edx, dword ptr [eax] 
005bfa28  push 0x40c928 
005bfa2d  push 0 
005bfa2f  push 4 
005bfa31  push eax 
005bfa32  call dword ptr [edx + 0x36c] 
005bfa38  push eax 
005bfa39  lea eax, [ebp - 0x28] 
005bfa3c  push eax 
005bfa3d  call esi 
005bfa3f  push eax 
005bfa40  lea ecx, [ebp - 0x50] 
005bfa43  push ecx 
005bfa44  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bfa4a  add esp, 0x10 
005bfa4d  push eax 
005bfa4e  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bfa54  push eax 
005bfa55  lea edx, [ebp - 0x2c] 
005bfa58  push edx 
005bfa59  call esi 
005bfa5b  lea ecx, [ebp - 0x30] 
005bfa5e  push ecx 
005bfa5f  lea edx, [ebp - 0x60] 
005bfa62  mov edi, eax 
005bfa64  push edx 
005bfa65  mov dword ptr [ebp - 0x58], 0xb 
005bfa6c  mov dword ptr [ebp - 0x60], 2 
005bfa73  mov eax, dword ptr [edi] 
005bfa75  push edi 
005bfa76  call dword ptr [eax + 0x24] 
005bfa79  test eax, eax 
005bfa7b  jge 0x5bfa8c 
005bfa7d  push 0x24 
005bfa7f  push 0x40c928 
005bfa84  push edi 
005bfa85  push eax 
005bfa86  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfa8c  mov eax, dword ptr [ebp - 0x30] 
005bfa8f  mov ecx, dword ptr [eax] 
005bfa91  lea edx, [ebp - 0x34] 
005bfa94  push edx 
005bfa95  push eax 
005bfa96  mov edi, eax 
005bfa98  call dword ptr [ecx + 0x34] 
005bfa9b  test eax, eax 
005bfa9d  jge 0x5bfaae 
005bfa9f  push 0x34 
005bfaa1  push 0x40c970 
005bfaa6  push edi 
005bfaa7  push eax 
005bfaa8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfaae  mov eax, dword ptr [ebp - 0x34] 
005bfab1  push eax 
005bfab2  lea eax, [ebp - 0x40] 
005bfab5  mov dword ptr [ebp - 0x34], 0 
005bfabc  mov edi, dword ptr [ebx] 
005bfabe  push eax 
005bfabf  call esi 
005bfac1  push eax 
005bfac2  push ebx 
005bfac3  call dword ptr [edi + 0x64] 
005bfac6  test eax, eax 
005bfac8  jge 0x5bfad9 
005bfaca  push 0x64 
005bfacc  push 0x40d8e0 
005bfad1  push ebx 
005bfad2  push eax 
005bfad3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfad9  lea ecx, [ebp - 0x3c] 
005bfadc  push ecx 
005bfadd  lea edx, [ebp - 0x40] 
005bfae0  push edx 
005bfae1  lea eax, [ebp - 0x38] 
005bfae4  push eax 
005bfae5  lea ecx, [ebp - 0x30] 
005bfae8  push ecx 
005bfae9  lea edx, [ebp - 0x2c] 
005bfaec  push edx 
005bfaed  lea eax, [ebp - 0x28] 
005bfaf0  push eax 
005bfaf1  push 6 
005bfaf3  call dword ptr [0x5ea300] __vbaFreeObjList
005bfaf9  add esp, 0x1c 
005bfafc  lea ecx, [ebp - 0x60] 
005bfaff  push ecx 
005bfb00  lea edx, [ebp - 0x50] 
005bfb03  push edx 
005bfb04  push 2 
005bfb06  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bfb0c  mov eax, dword ptr [0x5e05b0] 
005bfb11  add esp, 0xc 
005bfb14  test eax, eax 
005bfb16  jne 0x5bfb2d 
005bfb18  push 0x5e05b0 
005bfb1d  push 0x40802c 
005bfb22  call dword ptr [0x5ea460] __vbaNew2
005bfb28  mov eax, dword ptr [0x5e05b0] 
005bfb2d  mov ecx, dword ptr [eax] 
005bfb2f  push eax 
005bfb30  call dword ptr [ecx + 0x320] 
005bfb36  push eax 
005bfb37  lea edx, [ebp - 0x38] 
005bfb3a  push edx 
005bfb3b  call esi 
005bfb3d  lea ecx, [ebp - 0x3c] 
005bfb40  push ecx 
005bfb41  mov edi, eax 
005bfb43  mov eax, dword ptr [edi] 
005bfb45  push 3 
005bfb47  push edi 
005bfb48  call dword ptr [eax + 0x40] 
005bfb4b  test eax, eax 
005bfb4d  jge 0x5bfb5e 
005bfb4f  push 0x40 
005bfb51  push 0x40dadc 
005bfb56  push edi 
005bfb57  push eax 
005bfb58  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfb5e  mov eax, dword ptr [0x5e05b0] 
005bfb63  test eax, eax 
005bfb65  mov ebx, dword ptr [ebp - 0x3c] 
005bfb68  jne 0x5bfb7f 
005bfb6a  push 0x5e05b0 
005bfb6f  push 0x40802c 
005bfb74  call dword ptr [0x5ea460] __vbaNew2
005bfb7a  mov eax, dword ptr [0x5e05b0] 
005bfb7f  mov edx, dword ptr [eax] 
005bfb81  push 0x40c928 
005bfb86  push 0 
005bfb88  push 4 
005bfb8a  push eax 
005bfb8b  call dword ptr [edx + 0x36c] 
005bfb91  push eax 
005bfb92  lea eax, [ebp - 0x28] 
005bfb95  push eax 
005bfb96  call esi 
005bfb98  push eax 
005bfb99  lea ecx, [ebp - 0x50] 
005bfb9c  push ecx 
005bfb9d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bfba3  add esp, 0x10 
005bfba6  push eax 
005bfba7  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bfbad  push eax 
005bfbae  lea edx, [ebp - 0x2c] 
005bfbb1  push edx 
005bfbb2  call esi 
005bfbb4  lea ecx, [ebp - 0x30] 
005bfbb7  push ecx 
005bfbb8  lea edx, [ebp - 0x60] 
005bfbbb  mov edi, eax 
005bfbbd  push edx 
005bfbbe  mov dword ptr [ebp - 0x58], 0xc 
005bfbc5  mov dword ptr [ebp - 0x60], 2 
005bfbcc  mov eax, dword ptr [edi] 
005bfbce  push edi 
005bfbcf  call dword ptr [eax + 0x24] 
005bfbd2  test eax, eax 
005bfbd4  jge 0x5bfbe5 
005bfbd6  push 0x24 
005bfbd8  push 0x40c928 
005bfbdd  push edi 
005bfbde  push eax 
005bfbdf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfbe5  mov eax, dword ptr [ebp - 0x30] 
005bfbe8  mov ecx, dword ptr [eax] 
005bfbea  lea edx, [ebp - 0x34] 
005bfbed  push edx 
005bfbee  push eax 
005bfbef  mov edi, eax 
005bfbf1  call dword ptr [ecx + 0x34] 
005bfbf4  test eax, eax 
005bfbf6  jge 0x5bfc07 
005bfbf8  push 0x34 
005bfbfa  push 0x40c970 
005bfbff  push edi 
005bfc00  push eax 
005bfc01  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfc07  mov eax, dword ptr [ebp - 0x34] 
005bfc0a  push eax 
005bfc0b  lea eax, [ebp - 0x40] 
005bfc0e  mov dword ptr [ebp - 0x34], 0 
005bfc15  mov edi, dword ptr [ebx] 
005bfc17  push eax 
005bfc18  call esi 
005bfc1a  push eax 
005bfc1b  push ebx 
005bfc1c  call dword ptr [edi + 0x64] 
005bfc1f  test eax, eax 
005bfc21  jge 0x5bfc32 
005bfc23  push 0x64 
005bfc25  push 0x40d8e0 
005bfc2a  push ebx 
005bfc2b  push eax 
005bfc2c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfc32  lea ecx, [ebp - 0x3c] 
005bfc35  push ecx 
005bfc36  lea edx, [ebp - 0x40] 
005bfc39  push edx 
005bfc3a  lea eax, [ebp - 0x38] 
005bfc3d  push eax 
005bfc3e  lea ecx, [ebp - 0x30] 
005bfc41  push ecx 
005bfc42  lea edx, [ebp - 0x2c] 
005bfc45  push edx 
005bfc46  lea eax, [ebp - 0x28] 
005bfc49  push eax 
005bfc4a  push 6 
005bfc4c  call dword ptr [0x5ea300] __vbaFreeObjList
005bfc52  add esp, 0x1c 
005bfc55  lea ecx, [ebp - 0x60] 
005bfc58  push ecx 
005bfc59  lea edx, [ebp - 0x50] 
005bfc5c  push edx 
005bfc5d  push 2 
005bfc5f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bfc65  mov eax, dword ptr [0x5e0730] 
005bfc6a  add esp, 0xc 
005bfc6d  push eax 
005bfc6e  push 0x412394 
005bfc73  call dword ptr [0x5ea3bc] __vbaStrCmp
005bfc79  test eax, eax 
005bfc7b  jne 0x5bfdda 
005bfc81  mov eax, dword ptr [0x5e05b0] 
005bfc86  test eax, eax 
005bfc88  jne 0x5bfc9f 
005bfc8a  push 0x5e05b0 
005bfc8f  push 0x40802c 
005bfc94  call dword ptr [0x5ea460] __vbaNew2
005bfc9a  mov eax, dword ptr [0x5e05b0] 
005bfc9f  mov ecx, dword ptr [eax] 
005bfca1  push eax 
005bfca2  call dword ptr [ecx + 0x320] 
005bfca8  push eax 
005bfca9  lea edx, [ebp - 0x38] 
005bfcac  push edx 
005bfcad  call esi 
005bfcaf  lea ecx, [ebp - 0x3c] 
005bfcb2  push ecx 
005bfcb3  mov edi, eax 
005bfcb5  mov eax, dword ptr [edi] 
005bfcb7  push 0 
005bfcb9  push edi 
005bfcba  call dword ptr [eax + 0x40] 
005bfcbd  test eax, eax 
005bfcbf  jge 0x5bfcd0 
005bfcc1  push 0x40 
005bfcc3  push 0x40dadc 
005bfcc8  push edi 
005bfcc9  push eax 
005bfcca  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfcd0  mov eax, dword ptr [0x5e05b0] 
005bfcd5  test eax, eax 
005bfcd7  mov ebx, dword ptr [ebp - 0x3c] 
005bfcda  jne 0x5bfcf1 
005bfcdc  push 0x5e05b0 
005bfce1  push 0x40802c 
005bfce6  call dword ptr [0x5ea460] __vbaNew2
005bfcec  mov eax, dword ptr [0x5e05b0] 
005bfcf1  mov edx, dword ptr [eax] 
005bfcf3  push 0x40c928 
005bfcf8  push 0 
005bfcfa  push 4 
005bfcfc  push eax 
005bfcfd  call dword ptr [edx + 0x36c] 
005bfd03  push eax 
005bfd04  lea eax, [ebp - 0x28] 
005bfd07  push eax 
005bfd08  call esi 
005bfd0a  push eax 
005bfd0b  lea ecx, [ebp - 0x50] 
005bfd0e  push ecx 
005bfd0f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bfd15  add esp, 0x10 
005bfd18  push eax 
005bfd19  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bfd1f  push eax 
005bfd20  lea edx, [ebp - 0x2c] 
005bfd23  push edx 
005bfd24  call esi 
005bfd26  lea ecx, [ebp - 0x30] 
005bfd29  push ecx 
005bfd2a  lea edx, [ebp - 0x60] 
005bfd2d  mov edi, eax 
005bfd2f  push edx 
005bfd30  mov dword ptr [ebp - 0x58], 0xd 
005bfd37  mov dword ptr [ebp - 0x60], 2 
005bfd3e  mov eax, dword ptr [edi] 
005bfd40  push edi 
005bfd41  call dword ptr [eax + 0x24] 
005bfd44  test eax, eax 
005bfd46  jge 0x5bfd57 
005bfd48  push 0x24 
005bfd4a  push 0x40c928 
005bfd4f  push edi 
005bfd50  push eax 
005bfd51  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfd57  mov eax, dword ptr [ebp - 0x30] 
005bfd5a  mov ecx, dword ptr [eax] 
005bfd5c  lea edx, [ebp - 0x34] 
005bfd5f  push edx 
005bfd60  push eax 
005bfd61  mov edi, eax 
005bfd63  call dword ptr [ecx + 0x34] 
005bfd66  test eax, eax 
005bfd68  jge 0x5bfd79 
005bfd6a  push 0x34 
005bfd6c  push 0x40c970 
005bfd71  push edi 
005bfd72  push eax 
005bfd73  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfd79  mov eax, dword ptr [ebp - 0x34] 
005bfd7c  push eax 
005bfd7d  lea eax, [ebp - 0x40] 
005bfd80  mov dword ptr [ebp - 0x34], 0 
005bfd87  mov edi, dword ptr [ebx] 
005bfd89  push eax 
005bfd8a  call esi 
005bfd8c  push eax 
005bfd8d  push ebx 
005bfd8e  call dword ptr [edi + 0x64] 
005bfd91  test eax, eax 
005bfd93  jge 0x5bfda4 
005bfd95  push 0x64 
005bfd97  push 0x40d8e0 
005bfd9c  push ebx 
005bfd9d  push eax 
005bfd9e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfda4  lea ecx, [ebp - 0x3c] 
005bfda7  push ecx 
005bfda8  lea edx, [ebp - 0x40] 
005bfdab  push edx 
005bfdac  lea eax, [ebp - 0x38] 
005bfdaf  push eax 
005bfdb0  lea ecx, [ebp - 0x30] 
005bfdb3  push ecx 
005bfdb4  lea edx, [ebp - 0x2c] 
005bfdb7  push edx 
005bfdb8  lea eax, [ebp - 0x28] 
005bfdbb  push eax 
005bfdbc  push 6 
005bfdbe  call dword ptr [0x5ea300] __vbaFreeObjList
005bfdc4  add esp, 0x1c 
005bfdc7  lea ecx, [ebp - 0x60] 
005bfdca  push ecx 
005bfdcb  lea edx, [ebp - 0x50] 
005bfdce  push edx 
005bfdcf  push 2 
005bfdd1  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bfdd7  add esp, 0xc 
005bfdda  mov eax, dword ptr [0x5e0730] 
005bfddf  push eax 
005bfde0  push 0x41206c 
005bfde5  call dword ptr [0x5ea3bc] __vbaStrCmp
005bfdeb  test eax, eax 
005bfded  jne 0x5bff4c 
005bfdf3  mov eax, dword ptr [0x5e05b0] 
005bfdf8  test eax, eax 
005bfdfa  jne 0x5bfe11 
005bfdfc  push 0x5e05b0 
005bfe01  push 0x40802c 
005bfe06  call dword ptr [0x5ea460] __vbaNew2
005bfe0c  mov eax, dword ptr [0x5e05b0] 
005bfe11  mov ecx, dword ptr [eax] 
005bfe13  push eax 
005bfe14  call dword ptr [ecx + 0x320] 
005bfe1a  push eax 
005bfe1b  lea edx, [ebp - 0x38] 
005bfe1e  push edx 
005bfe1f  call esi 
005bfe21  lea ecx, [ebp - 0x3c] 
005bfe24  push ecx 
005bfe25  mov edi, eax 
005bfe27  mov eax, dword ptr [edi] 
005bfe29  push 1 
005bfe2b  push edi 
005bfe2c  call dword ptr [eax + 0x40] 
005bfe2f  test eax, eax 
005bfe31  jge 0x5bfe42 
005bfe33  push 0x40 
005bfe35  push 0x40dadc 
005bfe3a  push edi 
005bfe3b  push eax 
005bfe3c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfe42  mov eax, dword ptr [0x5e05b0] 
005bfe47  test eax, eax 
005bfe49  mov ebx, dword ptr [ebp - 0x3c] 
005bfe4c  jne 0x5bfe63 
005bfe4e  push 0x5e05b0 
005bfe53  push 0x40802c 
005bfe58  call dword ptr [0x5ea460] __vbaNew2
005bfe5e  mov eax, dword ptr [0x5e05b0] 
005bfe63  mov edx, dword ptr [eax] 
005bfe65  push 0x40c928 
005bfe6a  push 0 
005bfe6c  push 4 
005bfe6e  push eax 
005bfe6f  call dword ptr [edx + 0x36c] 
005bfe75  push eax 
005bfe76  lea eax, [ebp - 0x28] 
005bfe79  push eax 
005bfe7a  call esi 
005bfe7c  push eax 
005bfe7d  lea ecx, [ebp - 0x50] 
005bfe80  push ecx 
005bfe81  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bfe87  add esp, 0x10 
005bfe8a  push eax 
005bfe8b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bfe91  push eax 
005bfe92  lea edx, [ebp - 0x2c] 
005bfe95  push edx 
005bfe96  call esi 
005bfe98  lea ecx, [ebp - 0x30] 
005bfe9b  push ecx 
005bfe9c  lea edx, [ebp - 0x60] 
005bfe9f  mov edi, eax 
005bfea1  push edx 
005bfea2  mov dword ptr [ebp - 0x58], 0xe 
005bfea9  mov dword ptr [ebp - 0x60], 2 
005bfeb0  mov eax, dword ptr [edi] 
005bfeb2  push edi 
005bfeb3  call dword ptr [eax + 0x24] 
005bfeb6  test eax, eax 
005bfeb8  jge 0x5bfec9 
005bfeba  push 0x24 
005bfebc  push 0x40c928 
005bfec1  push edi 
005bfec2  push eax 
005bfec3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfec9  mov eax, dword ptr [ebp - 0x30] 
005bfecc  mov ecx, dword ptr [eax] 
005bfece  lea edx, [ebp - 0x34] 
005bfed1  push edx 
005bfed2  push eax 
005bfed3  mov edi, eax 
005bfed5  call dword ptr [ecx + 0x34] 
005bfed8  test eax, eax 
005bfeda  jge 0x5bfeeb 
005bfedc  push 0x34 
005bfede  push 0x40c970 
005bfee3  push edi 
005bfee4  push eax 
005bfee5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bfeeb  mov eax, dword ptr [ebp - 0x34] 
005bfeee  push eax 
005bfeef  lea eax, [ebp - 0x40] 
005bfef2  mov dword ptr [ebp - 0x34], 0 
005bfef9  mov edi, dword ptr [ebx] 
005bfefb  push eax 
005bfefc  call esi 
005bfefe  push eax 
005bfeff  push ebx 
005bff00  call dword ptr [edi + 0x64] 
005bff03  test eax, eax 
005bff05  jge 0x5bff16 
005bff07  push 0x64 
005bff09  push 0x40d8e0 
005bff0e  push ebx 
005bff0f  push eax 
005bff10  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bff16  lea ecx, [ebp - 0x3c] 
005bff19  push ecx 
005bff1a  lea edx, [ebp - 0x40] 
005bff1d  push edx 
005bff1e  lea eax, [ebp - 0x38] 
005bff21  push eax 
005bff22  lea ecx, [ebp - 0x30] 
005bff25  push ecx 
005bff26  lea edx, [ebp - 0x2c] 
005bff29  push edx 
005bff2a  lea eax, [ebp - 0x28] 
005bff2d  push eax 
005bff2e  push 6 
005bff30  call dword ptr [0x5ea300] __vbaFreeObjList
005bff36  add esp, 0x1c 
005bff39  lea ecx, [ebp - 0x60] 
005bff3c  push ecx 
005bff3d  lea edx, [ebp - 0x50] 
005bff40  push edx 
005bff41  push 2 
005bff43  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bff49  add esp, 0xc 
005bff4c  mov eax, dword ptr [0x5e0730] 
005bff51  push eax 
005bff52  push 0x412374 
005bff57  call dword ptr [0x5ea3bc] __vbaStrCmp
005bff5d  test eax, eax 
005bff5f  jne 0x5c00be 
005bff65  mov eax, dword ptr [0x5e05b0] 
005bff6a  test eax, eax 
005bff6c  jne 0x5bff83 
005bff6e  push 0x5e05b0 
005bff73  push 0x40802c 
005bff78  call dword ptr [0x5ea460] __vbaNew2
005bff7e  mov eax, dword ptr [0x5e05b0] 
005bff83  mov ecx, dword ptr [eax] 
005bff85  push eax 
005bff86  call dword ptr [ecx + 0x320] 
005bff8c  push eax 
005bff8d  lea edx, [ebp - 0x38] 
005bff90  push edx 
005bff91  call esi 
005bff93  lea ecx, [ebp - 0x3c] 
005bff96  push ecx 
005bff97  mov edi, eax 
005bff99  mov eax, dword ptr [edi] 
005bff9b  push 2 
005bff9d  push edi 
005bff9e  call dword ptr [eax + 0x40] 
005bffa1  test eax, eax 
005bffa3  jge 0x5bffb4 
005bffa5  push 0x40 
005bffa7  push 0x40dadc 
005bffac  push edi 
005bffad  push eax 
005bffae  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bffb4  mov eax, dword ptr [0x5e05b0] 
005bffb9  test eax, eax 
005bffbb  mov ebx, dword ptr [ebp - 0x3c] 
005bffbe  jne 0x5bffd5 
005bffc0  push 0x5e05b0 
005bffc5  push 0x40802c 
005bffca  call dword ptr [0x5ea460] __vbaNew2
005bffd0  mov eax, dword ptr [0x5e05b0] 
005bffd5  mov edx, dword ptr [eax] 
005bffd7  push 0x40c928 
005bffdc  push 0 
005bffde  push 4 
005bffe0  push eax 
005bffe1  call dword ptr [edx + 0x36c] 
005bffe7  push eax 
005bffe8  lea eax, [ebp - 0x28] 
005bffeb  push eax 
005bffec  call esi 
005bffee  push eax 
005bffef  lea ecx, [ebp - 0x50] 
005bfff2  push ecx 
005bfff3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bfff9  add esp, 0x10 
005bfffc  push eax 
005bfffd  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c0003  push eax 
005c0004  lea edx, [ebp - 0x2c] 
005c0007  push edx 
005c0008  call esi 
005c000a  lea ecx, [ebp - 0x30] 
005c000d  push ecx 
005c000e  lea edx, [ebp - 0x60] 
005c0011  mov edi, eax 
005c0013  push edx 
005c0014  mov dword ptr [ebp - 0x58], 0xf 
005c001b  mov dword ptr [ebp - 0x60], 2 
005c0022  mov eax, dword ptr [edi] 
005c0024  push edi 
005c0025  call dword ptr [eax + 0x24] 
005c0028  test eax, eax 
005c002a  jge 0x5c003b 
005c002c  push 0x24 
005c002e  push 0x40c928 
005c0033  push edi 
005c0034  push eax 
005c0035  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c003b  mov eax, dword ptr [ebp - 0x30] 
005c003e  mov ecx, dword ptr [eax] 
005c0040  lea edx, [ebp - 0x34] 
005c0043  push edx 
005c0044  push eax 
005c0045  mov edi, eax 
005c0047  call dword ptr [ecx + 0x34] 
005c004a  test eax, eax 
005c004c  jge 0x5c005d 
005c004e  push 0x34 
005c0050  push 0x40c970 
005c0055  push edi 
005c0056  push eax 
005c0057  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c005d  mov eax, dword ptr [ebp - 0x34] 
005c0060  push eax 
005c0061  lea eax, [ebp - 0x40] 
005c0064  mov dword ptr [ebp - 0x34], 0 
005c006b  mov edi, dword ptr [ebx] 
005c006d  push eax 
005c006e  call esi 
005c0070  push eax 
005c0071  push ebx 
005c0072  call dword ptr [edi + 0x64] 
005c0075  test eax, eax 
005c0077  jge 0x5c0088 
005c0079  push 0x64 
005c007b  push 0x40d8e0 
005c0080  push ebx 
005c0081  push eax 
005c0082  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0088  lea ecx, [ebp - 0x3c] 
005c008b  push ecx 
005c008c  lea edx, [ebp - 0x40] 
005c008f  push edx 
005c0090  lea eax, [ebp - 0x38] 
005c0093  push eax 
005c0094  lea ecx, [ebp - 0x30] 
005c0097  push ecx 
005c0098  lea edx, [ebp - 0x2c] 
005c009b  push edx 
005c009c  lea eax, [ebp - 0x28] 
005c009f  push eax 
005c00a0  push 6 
005c00a2  call dword ptr [0x5ea300] __vbaFreeObjList
005c00a8  add esp, 0x1c 
005c00ab  lea ecx, [ebp - 0x60] 
005c00ae  push ecx 
005c00af  lea edx, [ebp - 0x50] 
005c00b2  push edx 
005c00b3  push 2 
005c00b5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c00bb  add esp, 0xc 
005c00be  mov eax, dword ptr [0x5e0730] 
005c00c3  push eax 
005c00c4  push 0x4123a8 
005c00c9  call dword ptr [0x5ea3bc] __vbaStrCmp
005c00cf  test eax, eax 
005c00d1  jne 0x5c0a69 
005c00d7  mov eax, dword ptr [0x5e05b0] 
005c00dc  test eax, eax 
005c00de  jne 0x5c00f5 
005c00e0  push 0x5e05b0 
005c00e5  push 0x40802c 
005c00ea  call dword ptr [0x5ea460] __vbaNew2
005c00f0  mov eax, dword ptr [0x5e05b0] 
005c00f5  mov ecx, dword ptr [eax] 
005c00f7  push eax 
005c00f8  call dword ptr [ecx + 0x320] 
005c00fe  push eax 
005c00ff  lea edx, [ebp - 0x38] 
005c0102  push edx 
005c0103  call esi 
005c0105  lea ecx, [ebp - 0x3c] 
005c0108  push ecx 
005c0109  mov edi, eax 
005c010b  mov eax, dword ptr [edi] 
005c010d  push 3 
005c010f  push edi 
005c0110  call dword ptr [eax + 0x40] 
005c0113  test eax, eax 
005c0115  jge 0x5c0126 
005c0117  push 0x40 
005c0119  push 0x40dadc 
005c011e  push edi 
005c011f  push eax 
005c0120  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0126  mov eax, dword ptr [0x5e05b0] 
005c012b  test eax, eax 
005c012d  mov ebx, dword ptr [ebp - 0x3c] 
005c0130  jne 0x5c0147 
005c0132  push 0x5e05b0 
005c0137  push 0x40802c 
005c013c  call dword ptr [0x5ea460] __vbaNew2
005c0142  mov eax, dword ptr [0x5e05b0] 
005c0147  mov edx, dword ptr [eax] 
005c0149  push 0x40c928 
005c014e  push 0 
005c0150  push 4 
005c0152  push eax 
005c0153  call dword ptr [edx + 0x36c] 
005c0159  push eax 
005c015a  lea eax, [ebp - 0x28] 
005c015d  push eax 
005c015e  call esi 
005c0160  push eax 
005c0161  lea ecx, [ebp - 0x50] 
005c0164  push ecx 
005c0165  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c016b  add esp, 0x10 
005c016e  push eax 
005c016f  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c0175  push eax 
005c0176  lea edx, [ebp - 0x2c] 
005c0179  push edx 
005c017a  call esi 
005c017c  mov edi, eax 
005c017e  mov dword ptr [ebp - 0x58], 0x10 
005c0185  lea ecx, [ebp - 0x30] 
005c0188  push ecx 
005c0189  lea edx, [ebp - 0x60] 
005c018c  push edx 
005c018d  mov dword ptr [ebp - 0x60], 2 
005c0194  mov eax, dword ptr [edi] 
005c0196  push edi 
005c0197  call dword ptr [eax + 0x24] 
005c019a  test eax, eax 
005c019c  jge 0x5c01ad 
005c019e  push 0x24 
005c01a0  push 0x40c928 
005c01a5  push edi 
005c01a6  push eax 
005c01a7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c01ad  mov eax, dword ptr [ebp - 0x30] 
005c01b0  mov ecx, dword ptr [eax] 
005c01b2  lea edx, [ebp - 0x34] 
005c01b5  push edx 
005c01b6  push eax 
005c01b7  mov edi, eax 
005c01b9  call dword ptr [ecx + 0x34] 
005c01bc  test eax, eax 
005c01be  jge 0x5c01cf 
005c01c0  push 0x34 
005c01c2  push 0x40c970 
005c01c7  push edi 
005c01c8  push eax 
005c01c9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c01cf  mov eax, dword ptr [ebp - 0x34] 
005c01d2  push eax 
005c01d3  lea eax, [ebp - 0x40] 
005c01d6  mov dword ptr [ebp - 0x34], 0 
005c01dd  mov edi, dword ptr [ebx] 
005c01df  push eax 
005c01e0  call esi 
005c01e2  push eax 
005c01e3  push ebx 
005c01e4  call dword ptr [edi + 0x64] 
005c01e7  test eax, eax 
005c01e9  jge 0x5c0a33 
005c01ef  jmp 0x5c0a24 
005c01f4  mov ecx, 3 
005c01f9  call edi 
005c01fb  cmp bl, al 
005c01fd  jne 0x5c0a69 
005c0203  mov eax, dword ptr [0x5e05b0] 
005c0208  cmp eax, esi 
005c020a  jne 0x5c0221 
005c020c  push 0x5e05b0 
005c0211  push 0x40802c 
005c0216  call dword ptr [0x5ea460] __vbaNew2
005c021c  mov eax, dword ptr [0x5e05b0] 
005c0221  mov ecx, dword ptr [eax] 
005c0223  push eax 
005c0224  call dword ptr [ecx + 0x320] 
005c022a  mov esi, dword ptr [0x5ea358] 
005c0230  push eax 
005c0231  lea edx, [ebp - 0x38] 
005c0234  push edx 
005c0235  call esi 
005c0237  lea ecx, [ebp - 0x3c] 
005c023a  push ecx 
005c023b  mov edi, eax 
005c023d  mov eax, dword ptr [edi] 
005c023f  push 0 
005c0241  push edi 
005c0242  call dword ptr [eax + 0x40] 
005c0245  test eax, eax 
005c0247  jge 0x5c025c 
005c0249  mov ebx, dword ptr [0x5ea324] 
005c024f  push 0x40 
005c0251  push 0x40dadc 
005c0256  push edi 
005c0257  push eax 
005c0258  call ebx 
005c025a  jmp 0x5c0262 
005c025c  mov ebx, dword ptr [0x5ea324] 
005c0262  mov eax, dword ptr [0x5e05b0] 
005c0267  test eax, eax 
005c0269  mov edx, dword ptr [ebp - 0x3c] 
005c026c  mov dword ptr [ebp - 0x8c], edx 
005c0272  jne 0x5c0289 
005c0274  push 0x5e05b0 
005c0279  push 0x40802c 
005c027e  call dword ptr [0x5ea460] __vbaNew2
005c0284  mov eax, dword ptr [0x5e05b0] 
005c0289  mov ecx, dword ptr [eax] 
005c028b  push 0x40c928 
005c0290  push 0 
005c0292  push 4 
005c0294  push eax 
005c0295  call dword ptr [ecx + 0x36c] 
005c029b  push eax 
005c029c  lea edx, [ebp - 0x28] 
005c029f  push edx 
005c02a0  call esi 
005c02a2  push eax 
005c02a3  lea eax, [ebp - 0x50] 
005c02a6  push eax 
005c02a7  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c02ad  add esp, 0x10 
005c02b0  push eax 
005c02b1  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c02b7  push eax 
005c02b8  lea ecx, [ebp - 0x2c] 
005c02bb  push ecx 
005c02bc  call esi 
005c02be  mov edi, eax 
005c02c0  lea eax, [ebp - 0x30] 
005c02c3  push eax 
005c02c4  lea ecx, [ebp - 0x60] 
005c02c7  push ecx 
005c02c8  mov dword ptr [ebp - 0x58], 0x11 
005c02cf  mov dword ptr [ebp - 0x60], 2 
005c02d6  mov edx, dword ptr [edi] 
005c02d8  push edi 
005c02d9  call dword ptr [edx + 0x24] 
005c02dc  test eax, eax 
005c02de  jge 0x5c02eb 
005c02e0  push 0x24 
005c02e2  push 0x40c928 
005c02e7  push edi 
005c02e8  push eax 
005c02e9  call ebx 
005c02eb  mov eax, dword ptr [ebp - 0x30] 
005c02ee  mov edx, dword ptr [eax] 
005c02f0  lea ecx, [ebp - 0x34] 
005c02f3  push ecx 
005c02f4  push eax 
005c02f5  mov edi, eax 
005c02f7  call dword ptr [edx + 0x34] 
005c02fa  test eax, eax 
005c02fc  jge 0x5c0309 
005c02fe  push 0x34 
005c0300  push 0x40c970 
005c0305  push edi 
005c0306  push eax 
005c0307  call ebx 
005c0309  mov eax, dword ptr [ebp - 0x34] 
005c030c  mov edx, dword ptr [ebp - 0x8c] 
005c0312  push eax 
005c0313  lea eax, [ebp - 0x40] 
005c0316  mov dword ptr [ebp - 0x34], 0 
005c031d  mov edi, dword ptr [edx] 
005c031f  push eax 
005c0320  call esi 
005c0322  mov dword ptr [ebp - 0x100], edi 
005c0328  mov edi, dword ptr [ebp - 0x8c] 
005c032e  mov ecx, dword ptr [ebp - 0x100] 
005c0334  push eax 
005c0335  push edi 
005c0336  call dword ptr [ecx + 0x64] 
005c0339  test eax, eax 
005c033b  jge 0x5c0348 
005c033d  push 0x64 
005c033f  push 0x40d8e0 
005c0344  push edi 
005c0345  push eax 
005c0346  call ebx 
005c0348  lea edx, [ebp - 0x3c] 
005c034b  push edx 
005c034c  lea eax, [ebp - 0x40] 
005c034f  push eax 
005c0350  lea ecx, [ebp - 0x38] 
005c0353  push ecx 
005c0354  lea edx, [ebp - 0x30] 
005c0357  push edx 
005c0358  lea eax, [ebp - 0x2c] 
005c035b  push eax 
005c035c  lea ecx, [ebp - 0x28] 
005c035f  push ecx 
005c0360  push 6 
005c0362  call dword ptr [0x5ea300] __vbaFreeObjList
005c0368  add esp, 0x1c 
005c036b  lea edx, [ebp - 0x60] 
005c036e  push edx 
005c036f  lea eax, [ebp - 0x50] 
005c0372  push eax 
005c0373  push 2 
005c0375  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c037b  mov eax, dword ptr [0x5e05b0] 
005c0380  add esp, 0xc 
005c0383  test eax, eax 
005c0385  jne 0x5c039c 
005c0387  push 0x5e05b0 
005c038c  push 0x40802c 
005c0391  call dword ptr [0x5ea460] __vbaNew2
005c0397  mov eax, dword ptr [0x5e05b0] 
005c039c  mov ecx, dword ptr [eax] 
005c039e  push eax 
005c039f  call dword ptr [ecx + 0x320] 
005c03a5  push eax 
005c03a6  lea edx, [ebp - 0x38] 
005c03a9  push edx 
005c03aa  call esi 
005c03ac  lea ecx, [ebp - 0x3c] 
005c03af  push ecx 
005c03b0  mov edi, eax 
005c03b2  mov eax, dword ptr [edi] 
005c03b4  push 1 
005c03b6  push edi 
005c03b7  call dword ptr [eax + 0x40] 
005c03ba  test eax, eax 
005c03bc  jge 0x5c03c9 
005c03be  push 0x40 
005c03c0  push 0x40dadc 
005c03c5  push edi 
005c03c6  push eax 
005c03c7  call ebx 
005c03c9  mov eax, dword ptr [0x5e05b0] 
005c03ce  test eax, eax 
005c03d0  mov ebx, dword ptr [ebp - 0x3c] 
005c03d3  jne 0x5c03ea 
005c03d5  push 0x5e05b0 
005c03da  push 0x40802c 
005c03df  call dword ptr [0x5ea460] __vbaNew2
005c03e5  mov eax, dword ptr [0x5e05b0] 
005c03ea  mov edx, dword ptr [eax] 
005c03ec  push 0x40c928 
005c03f1  push 0 
005c03f3  push 4 
005c03f5  push eax 
005c03f6  call dword ptr [edx + 0x36c] 
005c03fc  push eax 
005c03fd  lea eax, [ebp - 0x28] 
005c0400  push eax 
005c0401  call esi 
005c0403  push eax 
005c0404  lea ecx, [ebp - 0x50] 
005c0407  push ecx 
005c0408  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c040e  add esp, 0x10 
005c0411  push eax 
005c0412  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c0418  push eax 
005c0419  lea edx, [ebp - 0x2c] 
005c041c  push edx 
005c041d  call esi 
005c041f  lea ecx, [ebp - 0x30] 
005c0422  push ecx 
005c0423  lea edx, [ebp - 0x60] 
005c0426  mov edi, eax 
005c0428  push edx 
005c0429  mov dword ptr [ebp - 0x58], 0x12 
005c0430  mov dword ptr [ebp - 0x60], 2 
005c0437  mov eax, dword ptr [edi] 
005c0439  push edi 
005c043a  call dword ptr [eax + 0x24] 
005c043d  test eax, eax 
005c043f  jge 0x5c0450 
005c0441  push 0x24 
005c0443  push 0x40c928 
005c0448  push edi 
005c0449  push eax 
005c044a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0450  mov eax, dword ptr [ebp - 0x30] 
005c0453  mov ecx, dword ptr [eax] 
005c0455  lea edx, [ebp - 0x34] 
005c0458  push edx 
005c0459  push eax 
005c045a  mov edi, eax 
005c045c  call dword ptr [ecx + 0x34] 
005c045f  test eax, eax 
005c0461  jge 0x5c0472 
005c0463  push 0x34 
005c0465  push 0x40c970 
005c046a  push edi 
005c046b  push eax 
005c046c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0472  mov eax, dword ptr [ebp - 0x34] 
005c0475  push eax 
005c0476  lea eax, [ebp - 0x40] 
005c0479  mov dword ptr [ebp - 0x34], 0 
005c0480  mov edi, dword ptr [ebx] 
005c0482  push eax 
005c0483  call esi 
005c0485  push eax 
005c0486  push ebx 
005c0487  call dword ptr [edi + 0x64] 
005c048a  test eax, eax 
005c048c  jge 0x5c049d 
005c048e  push 0x64 
005c0490  push 0x40d8e0 
005c0495  push ebx 
005c0496  push eax 
005c0497  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c049d  lea ecx, [ebp - 0x3c] 
005c04a0  push ecx 
005c04a1  lea edx, [ebp - 0x40] 
005c04a4  push edx 
005c04a5  lea eax, [ebp - 0x38] 
005c04a8  push eax 
005c04a9  lea ecx, [ebp - 0x30] 
005c04ac  push ecx 
005c04ad  lea edx, [ebp - 0x2c] 
005c04b0  push edx 
005c04b1  lea eax, [ebp - 0x28] 
005c04b4  push eax 
005c04b5  push 6 
005c04b7  call dword ptr [0x5ea300] __vbaFreeObjList
005c04bd  add esp, 0x1c 
005c04c0  lea ecx, [ebp - 0x60] 
005c04c3  push ecx 
005c04c4  lea edx, [ebp - 0x50] 
005c04c7  push edx 
005c04c8  push 2 
005c04ca  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c04d0  mov eax, dword ptr [0x5e05b0] 
005c04d5  add esp, 0xc 
005c04d8  test eax, eax 
005c04da  jne 0x5c04f1 
005c04dc  push 0x5e05b0 
005c04e1  push 0x40802c 
005c04e6  call dword ptr [0x5ea460] __vbaNew2
005c04ec  mov eax, dword ptr [0x5e05b0] 
005c04f1  mov ecx, dword ptr [eax] 
005c04f3  push eax 
005c04f4  call dword ptr [ecx + 0x320] 
005c04fa  push eax 
005c04fb  lea edx, [ebp - 0x38] 
005c04fe  push edx 
005c04ff  call esi 
005c0501  lea ecx, [ebp - 0x3c] 
005c0504  push ecx 
005c0505  mov edi, eax 
005c0507  mov eax, dword ptr [edi] 
005c0509  push 2 
005c050b  push edi 
005c050c  call dword ptr [eax + 0x40] 
005c050f  test eax, eax 
005c0511  jge 0x5c0522 
005c0513  push 0x40 
005c0515  push 0x40dadc 
005c051a  push edi 
005c051b  push eax 
005c051c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0522  mov eax, dword ptr [0x5e05b0] 
005c0527  test eax, eax 
005c0529  mov ebx, dword ptr [ebp - 0x3c] 
005c052c  jne 0x5c0543 
005c052e  push 0x5e05b0 
005c0533  push 0x40802c 
005c0538  call dword ptr [0x5ea460] __vbaNew2
005c053e  mov eax, dword ptr [0x5e05b0] 
005c0543  mov edx, dword ptr [eax] 
005c0545  push 0x40c928 
005c054a  push 0 
005c054c  push 4 
005c054e  push eax 
005c054f  call dword ptr [edx + 0x36c] 
005c0555  push eax 
005c0556  lea eax, [ebp - 0x28] 
005c0559  push eax 
005c055a  call esi 
005c055c  push eax 
005c055d  lea ecx, [ebp - 0x50] 
005c0560  push ecx 
005c0561  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c0567  add esp, 0x10 
005c056a  push eax 
005c056b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c0571  push eax 
005c0572  lea edx, [ebp - 0x2c] 
005c0575  push edx 
005c0576  call esi 
005c0578  lea ecx, [ebp - 0x30] 
005c057b  push ecx 
005c057c  lea edx, [ebp - 0x60] 
005c057f  mov edi, eax 
005c0581  push edx 
005c0582  mov dword ptr [ebp - 0x58], 0x13 
005c0589  mov dword ptr [ebp - 0x60], 2 
005c0590  mov eax, dword ptr [edi] 
005c0592  push edi 
005c0593  call dword ptr [eax + 0x24] 
005c0596  test eax, eax 
005c0598  jge 0x5c05a9 
005c059a  push 0x24 
005c059c  push 0x40c928 
005c05a1  push edi 
005c05a2  push eax 
005c05a3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c05a9  mov eax, dword ptr [ebp - 0x30] 
005c05ac  mov ecx, dword ptr [eax] 
005c05ae  lea edx, [ebp - 0x34] 
005c05b1  push edx 
005c05b2  push eax 
005c05b3  mov edi, eax 
005c05b5  call dword ptr [ecx + 0x34] 
005c05b8  test eax, eax 
005c05ba  jge 0x5c05cb 
005c05bc  push 0x34 
005c05be  push 0x40c970 
005c05c3  push edi 
005c05c4  push eax 
005c05c5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c05cb  mov eax, dword ptr [ebp - 0x34] 
005c05ce  push eax 
005c05cf  lea eax, [ebp - 0x40] 
005c05d2  mov dword ptr [ebp - 0x34], 0 
005c05d9  mov edi, dword ptr [ebx] 
005c05db  push eax 
005c05dc  call esi 
005c05de  push eax 
005c05df  push ebx 
005c05e0  call dword ptr [edi + 0x64] 
005c05e3  test eax, eax 
005c05e5  jge 0x5c05f6 
005c05e7  push 0x64 
005c05e9  push 0x40d8e0 
005c05ee  push ebx 
005c05ef  push eax 
005c05f0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c05f6  lea ecx, [ebp - 0x3c] 
005c05f9  push ecx 
005c05fa  lea edx, [ebp - 0x40] 
005c05fd  push edx 
005c05fe  lea eax, [ebp - 0x38] 
005c0601  push eax 
005c0602  lea ecx, [ebp - 0x30] 
005c0605  push ecx 
005c0606  lea edx, [ebp - 0x2c] 
005c0609  push edx 
005c060a  lea eax, [ebp - 0x28] 
005c060d  push eax 
005c060e  push 6 
005c0610  call dword ptr [0x5ea300] __vbaFreeObjList
005c0616  add esp, 0x1c 
005c0619  lea ecx, [ebp - 0x60] 
005c061c  push ecx 
005c061d  lea edx, [ebp - 0x50] 
005c0620  push edx 
005c0621  push 2 
005c0623  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c0629  mov eax, dword ptr [0x5e05b0] 
005c062e  add esp, 0xc 
005c0631  test eax, eax 
005c0633  jne 0x5c064a 
005c0635  push 0x5e05b0 
005c063a  push 0x40802c 
005c063f  call dword ptr [0x5ea460] __vbaNew2
005c0645  mov eax, dword ptr [0x5e05b0] 
005c064a  mov ecx, dword ptr [eax] 
005c064c  push eax 
005c064d  call dword ptr [ecx + 0x320] 
005c0653  push eax 
005c0654  lea edx, [ebp - 0x38] 
005c0657  push edx 
005c0658  call esi 
005c065a  lea ecx, [ebp - 0x3c] 
005c065d  push ecx 
005c065e  mov edi, eax 
005c0660  mov eax, dword ptr [edi] 
005c0662  push 3 
005c0664  push edi 
005c0665  call dword ptr [eax + 0x40] 
005c0668  test eax, eax 
005c066a  jge 0x5c067b 
005c066c  push 0x40 
005c066e  push 0x40dadc 
005c0673  push edi 
005c0674  push eax 
005c0675  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c067b  mov eax, dword ptr [0x5e05b0] 
005c0680  test eax, eax 
005c0682  mov ebx, dword ptr [ebp - 0x3c] 
005c0685  jne 0x5c069c 
005c0687  push 0x5e05b0 
005c068c  push 0x40802c 
005c0691  call dword ptr [0x5ea460] __vbaNew2
005c0697  mov eax, dword ptr [0x5e05b0] 
005c069c  mov edx, dword ptr [eax] 
005c069e  push 0x40c928 
005c06a3  push 0 
005c06a5  push 4 
005c06a7  push eax 
005c06a8  call dword ptr [edx + 0x36c] 
005c06ae  push eax 
005c06af  lea eax, [ebp - 0x28] 
005c06b2  push eax 
005c06b3  call esi 
005c06b5  push eax 
005c06b6  lea ecx, [ebp - 0x50] 
005c06b9  push ecx 
005c06ba  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c06c0  add esp, 0x10 
005c06c3  push eax 
005c06c4  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c06ca  push eax 
005c06cb  lea edx, [ebp - 0x2c] 
005c06ce  push edx 
005c06cf  call esi 
005c06d1  lea ecx, [ebp - 0x30] 
005c06d4  push ecx 
005c06d5  lea edx, [ebp - 0x60] 
005c06d8  mov edi, eax 
005c06da  push edx 
005c06db  mov dword ptr [ebp - 0x58], 0x14 
005c06e2  mov dword ptr [ebp - 0x60], 2 
005c06e9  mov eax, dword ptr [edi] 
005c06eb  push edi 
005c06ec  call dword ptr [eax + 0x24] 
005c06ef  test eax, eax 
005c06f1  jge 0x5c0702 
005c06f3  push 0x24 
005c06f5  push 0x40c928 
005c06fa  push edi 
005c06fb  push eax 
005c06fc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0702  mov eax, dword ptr [ebp - 0x30] 
005c0705  mov ecx, dword ptr [eax] 
005c0707  lea edx, [ebp - 0x34] 
005c070a  push edx 
005c070b  push eax 
005c070c  mov edi, eax 
005c070e  call dword ptr [ecx + 0x34] 
005c0711  test eax, eax 
005c0713  jge 0x5c0724 
005c0715  push 0x34 
005c0717  push 0x40c970 
005c071c  push edi 
005c071d  push eax 
005c071e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0724  mov eax, dword ptr [ebp - 0x34] 
005c0727  push eax 
005c0728  lea eax, [ebp - 0x40] 
005c072b  mov dword ptr [ebp - 0x34], 0 
005c0732  mov edi, dword ptr [ebx] 
005c0734  push eax 
005c0735  call esi 
005c0737  push eax 
005c0738  push ebx 
005c0739  call dword ptr [edi + 0x64] 
005c073c  test eax, eax 
005c073e  jge 0x5c074f 
005c0740  push 0x64 
005c0742  push 0x40d8e0 
005c0747  push ebx 
005c0748  push eax 
005c0749  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c074f  lea ecx, [ebp - 0x3c] 
005c0752  push ecx 
005c0753  lea edx, [ebp - 0x40] 
005c0756  push edx 
005c0757  lea eax, [ebp - 0x38] 
005c075a  push eax 
005c075b  lea ecx, [ebp - 0x30] 
005c075e  push ecx 
005c075f  lea edx, [ebp - 0x2c] 
005c0762  push edx 
005c0763  lea eax, [ebp - 0x28] 
005c0766  push eax 
005c0767  push 6 
005c0769  call dword ptr [0x5ea300] __vbaFreeObjList
005c076f  add esp, 0x1c 
005c0772  lea ecx, [ebp - 0x60] 
005c0775  push ecx 
005c0776  lea edx, [ebp - 0x50] 
005c0779  push edx 
005c077a  push 2 
005c077c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c0782  mov eax, dword ptr [0x5e0734] 
005c0787  add esp, 0xc 
005c078a  push eax 
005c078b  push 0x410938 
005c0790  call dword ptr [0x5ea3bc] __vbaStrCmp
005c0796  test eax, eax 
005c0798  jne 0x5c08f7 
005c079e  mov eax, dword ptr [0x5e05b0] 
005c07a3  test eax, eax 
005c07a5  jne 0x5c07bc 
005c07a7  push 0x5e05b0 
005c07ac  push 0x40802c 
005c07b1  call dword ptr [0x5ea460] __vbaNew2
005c07b7  mov eax, dword ptr [0x5e05b0] 
005c07bc  mov ecx, dword ptr [eax] 
005c07be  push eax 
005c07bf  call dword ptr [ecx + 0x320] 
005c07c5  push eax 
005c07c6  lea edx, [ebp - 0x38] 
005c07c9  push edx 
005c07ca  call esi 
005c07cc  lea ecx, [ebp - 0x3c] 
005c07cf  push ecx 
005c07d0  mov edi, eax 
005c07d2  mov eax, dword ptr [edi] 
005c07d4  push 0 
005c07d6  push edi 
005c07d7  call dword ptr [eax + 0x40] 
005c07da  test eax, eax 
005c07dc  jge 0x5c07ed 
005c07de  push 0x40 
005c07e0  push 0x40dadc 
005c07e5  push edi 
005c07e6  push eax 
005c07e7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c07ed  mov eax, dword ptr [0x5e05b0] 
005c07f2  test eax, eax 
005c07f4  mov ebx, dword ptr [ebp - 0x3c] 
005c07f7  jne 0x5c080e 
005c07f9  push 0x5e05b0 
005c07fe  push 0x40802c 
005c0803  call dword ptr [0x5ea460] __vbaNew2
005c0809  mov eax, dword ptr [0x5e05b0] 
005c080e  mov edx, dword ptr [eax] 
005c0810  push 0x40c928 
005c0815  push 0 
005c0817  push 4 
005c0819  push eax 
005c081a  call dword ptr [edx + 0x36c] 
005c0820  push eax 
005c0821  lea eax, [ebp - 0x28] 
005c0824  push eax 
005c0825  call esi 
005c0827  push eax 
005c0828  lea ecx, [ebp - 0x50] 
005c082b  push ecx 
005c082c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c0832  add esp, 0x10 
005c0835  push eax 
005c0836  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c083c  push eax 
005c083d  lea edx, [ebp - 0x2c] 
005c0840  push edx 
005c0841  call esi 
005c0843  lea ecx, [ebp - 0x30] 
005c0846  push ecx 
005c0847  lea edx, [ebp - 0x60] 
005c084a  mov edi, eax 
005c084c  push edx 
005c084d  mov dword ptr [ebp - 0x58], 0x15 
005c0854  mov dword ptr [ebp - 0x60], 2 
005c085b  mov eax, dword ptr [edi] 
005c085d  push edi 
005c085e  call dword ptr [eax + 0x24] 
005c0861  test eax, eax 
005c0863  jge 0x5c0874 
005c0865  push 0x24 
005c0867  push 0x40c928 
005c086c  push edi 
005c086d  push eax 
005c086e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0874  mov eax, dword ptr [ebp - 0x30] 
005c0877  mov ecx, dword ptr [eax] 
005c0879  lea edx, [ebp - 0x34] 
005c087c  push edx 
005c087d  push eax 
005c087e  mov edi, eax 
005c0880  call dword ptr [ecx + 0x34] 
005c0883  test eax, eax 
005c0885  jge 0x5c0896 
005c0887  push 0x34 
005c0889  push 0x40c970 
005c088e  push edi 
005c088f  push eax 
005c0890  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0896  mov eax, dword ptr [ebp - 0x34] 
005c0899  push eax 
005c089a  lea eax, [ebp - 0x40] 
005c089d  mov dword ptr [ebp - 0x34], 0 
005c08a4  mov edi, dword ptr [ebx] 
005c08a6  push eax 
005c08a7  call esi 
005c08a9  push eax 
005c08aa  push ebx 
005c08ab  call dword ptr [edi + 0x64] 
005c08ae  test eax, eax 
005c08b0  jge 0x5c08c1 
005c08b2  push 0x64 
005c08b4  push 0x40d8e0 
005c08b9  push ebx 
005c08ba  push eax 
005c08bb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c08c1  lea ecx, [ebp - 0x3c] 
005c08c4  push ecx 
005c08c5  lea edx, [ebp - 0x40] 
005c08c8  push edx 
005c08c9  lea eax, [ebp - 0x38] 
005c08cc  push eax 
005c08cd  lea ecx, [ebp - 0x30] 
005c08d0  push ecx 
005c08d1  lea edx, [ebp - 0x2c] 
005c08d4  push edx 
005c08d5  lea eax, [ebp - 0x28] 
005c08d8  push eax 
005c08d9  push 6 
005c08db  call dword ptr [0x5ea300] __vbaFreeObjList
005c08e1  add esp, 0x1c 
005c08e4  lea ecx, [ebp - 0x60] 
005c08e7  push ecx 
005c08e8  lea edx, [ebp - 0x50] 
005c08eb  push edx 
005c08ec  push 2 
005c08ee  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c08f4  add esp, 0xc 
005c08f7  mov eax, dword ptr [0x5e0734] 
005c08fc  push eax 
005c08fd  push 0x4123e0 
005c0902  call dword ptr [0x5ea3bc] __vbaStrCmp
005c0908  test eax, eax 
005c090a  jne 0x5c0a69 
005c0910  mov eax, dword ptr [0x5e05b0] 
005c0915  test eax, eax 
005c0917  jne 0x5c092e 
005c0919  push 0x5e05b0 
005c091e  push 0x40802c 
005c0923  call dword ptr [0x5ea460] __vbaNew2
005c0929  mov eax, dword ptr [0x5e05b0] 
005c092e  mov ecx, dword ptr [eax] 
005c0930  push eax 
005c0931  call dword ptr [ecx + 0x320] 
005c0937  push eax 
005c0938  lea edx, [ebp - 0x38] 
005c093b  push edx 
005c093c  call esi 
005c093e  lea ecx, [ebp - 0x3c] 
005c0941  push ecx 
005c0942  mov edi, eax 
005c0944  mov eax, dword ptr [edi] 
005c0946  push 1 
005c0948  push edi 
005c0949  call dword ptr [eax + 0x40] 
005c094c  test eax, eax 
005c094e  jge 0x5c095f 
005c0950  push 0x40 
005c0952  push 0x40dadc 
005c0957  push edi 
005c0958  push eax 
005c0959  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c095f  mov eax, dword ptr [0x5e05b0] 
005c0964  test eax, eax 
005c0966  mov ebx, dword ptr [ebp - 0x3c] 
005c0969  jne 0x5c0980 
005c096b  push 0x5e05b0 
005c0970  push 0x40802c 
005c0975  call dword ptr [0x5ea460] __vbaNew2
005c097b  mov eax, dword ptr [0x5e05b0] 
005c0980  mov edx, dword ptr [eax] 
005c0982  push 0x40c928 
005c0987  push 0 
005c0989  push 4 
005c098b  push eax 
005c098c  call dword ptr [edx + 0x36c] 
005c0992  push eax 
005c0993  lea eax, [ebp - 0x28] 
005c0996  push eax 
005c0997  call esi 
005c0999  push eax 
005c099a  lea ecx, [ebp - 0x50] 
005c099d  push ecx 
005c099e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c09a4  add esp, 0x10 
005c09a7  push eax 
005c09a8  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c09ae  push eax 
005c09af  lea edx, [ebp - 0x2c] 
005c09b2  push edx 
005c09b3  call esi 
005c09b5  lea ecx, [ebp - 0x30] 
005c09b8  push ecx 
005c09b9  lea edx, [ebp - 0x60] 
005c09bc  mov edi, eax 
005c09be  push edx 
005c09bf  mov dword ptr [ebp - 0x58], 0x16 
005c09c6  mov dword ptr [ebp - 0x60], 2 
005c09cd  mov eax, dword ptr [edi] 
005c09cf  push edi 
005c09d0  call dword ptr [eax + 0x24] 
005c09d3  test eax, eax 
005c09d5  jge 0x5c09e6 
005c09d7  push 0x24 
005c09d9  push 0x40c928 
005c09de  push edi 
005c09df  push eax 
005c09e0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c09e6  mov eax, dword ptr [ebp - 0x30] 
005c09e9  mov ecx, dword ptr [eax] 
005c09eb  lea edx, [ebp - 0x34] 
005c09ee  push edx 
005c09ef  push eax 
005c09f0  mov edi, eax 
005c09f2  call dword ptr [ecx + 0x34] 
005c09f5  test eax, eax 
005c09f7  jge 0x5c0a08 
005c09f9  push 0x34 
005c09fb  push 0x40c970 
005c0a00  push edi 
005c0a01  push eax 
005c0a02  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0a08  mov eax, dword ptr [ebp - 0x34] 
005c0a0b  push eax 
005c0a0c  lea eax, [ebp - 0x40] 
005c0a0f  mov dword ptr [ebp - 0x34], 0 
005c0a16  mov edi, dword ptr [ebx] 
005c0a18  push eax 
005c0a19  call esi 
005c0a1b  push eax 
005c0a1c  push ebx 
005c0a1d  call dword ptr [edi + 0x64] 
005c0a20  test eax, eax 
005c0a22  jge 0x5c0a33 
005c0a24  push 0x64 
005c0a26  push 0x40d8e0 
005c0a2b  push ebx 
005c0a2c  push eax 
005c0a2d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0a33  lea ecx, [ebp - 0x3c] 
005c0a36  push ecx 
005c0a37  lea edx, [ebp - 0x40] 
005c0a3a  push edx 
005c0a3b  lea eax, [ebp - 0x38] 
005c0a3e  push eax 
005c0a3f  lea ecx, [ebp - 0x30] 
005c0a42  push ecx 
005c0a43  lea edx, [ebp - 0x2c] 
005c0a46  push edx 
005c0a47  lea eax, [ebp - 0x28] 
005c0a4a  push eax 
005c0a4b  push 6 
005c0a4d  call dword ptr [0x5ea300] __vbaFreeObjList
005c0a53  add esp, 0x1c 
005c0a56  lea ecx, [ebp - 0x60] 
005c0a59  push ecx 
005c0a5a  lea edx, [ebp - 0x50] 
005c0a5d  push edx 
005c0a5e  push 2 
005c0a60  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c0a66  add esp, 0xc 
005c0a69  push 0x5c0abb 
005c0a6e  jmp 0x5c0aba 
005c0a70  test byte ptr [ebp - 4], 4 
005c0a74  je 0x5c0a7f 
005c0a76  lea ecx, [ebp - 0x24] 
005c0a79  call dword ptr [0x5ea2d8] __vbaFreeVar
005c0a7f  lea eax, [ebp - 0x40] 
005c0a82  push eax 
005c0a83  lea ecx, [ebp - 0x3c] 
005c0a86  push ecx 
005c0a87  lea edx, [ebp - 0x38] 
005c0a8a  push edx 
005c0a8b  lea eax, [ebp - 0x34] 
005c0a8e  push eax 
005c0a8f  lea ecx, [ebp - 0x30] 
005c0a92  push ecx 
005c0a93  lea edx, [ebp - 0x2c] 
005c0a96  push edx 
005c0a97  lea eax, [ebp - 0x28] 
005c0a9a  push eax 
005c0a9b  push 7 
005c0a9d  call dword ptr [0x5ea300] __vbaFreeObjList
005c0aa3  add esp, 0x20 
005c0aa6  lea ecx, [ebp - 0x60] 
005c0aa9  push ecx 
005c0aaa  lea edx, [ebp - 0x50] 
005c0aad  push edx 
005c0aae  push 2 
005c0ab0  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c0ab6  add esp, 0xc 
005c0ab9  ret  
005c0aba  ret  
005c0abb  mov eax, dword ptr [ebp + 8] 
005c0abe  mov edx, dword ptr [ebp - 0x24] 
005c0ac1  mov ecx, eax 
005c0ac3  mov dword ptr [ecx], edx 
005c0ac5  mov edx, dword ptr [ebp - 0x20] 
005c0ac8  mov dword ptr [ecx + 4], edx 
005c0acb  mov edx, dword ptr [ebp - 0x1c] 
005c0ace  mov dword ptr [ecx + 8], edx 
005c0ad1  mov edx, dword ptr [ebp - 0x18] 
005c0ad4  pop edi 
005c0ad5  mov dword ptr [ecx + 0xc], edx 
005c0ad8  mov ecx, dword ptr [ebp - 0x14] 
005c0adb  pop esi 
005c0adc  mov dword ptr fs:[0], ecx 
005c0ae3  pop ebx 
005c0ae4  mov esp, ebp 
005c0ae6  pop ebp 
005c0ae7  ret 8 
005c0aea  nop  
005c0aeb  nop  
005c0aec  nop  
005c0aed  nop  
005c0aee  nop  
005c0aef  nop  
