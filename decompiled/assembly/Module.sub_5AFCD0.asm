005afcd0  push ebp 
005afcd1  mov ebp, esp 
005afcd3  sub esp, 8 
005afcd6  push 0x402376 
005afcdb  mov eax, dword ptr fs:[0] 
005afce1  push eax 
005afce2  mov dword ptr fs:[0], esp 
005afce9  sub esp, 0x1c 
005afcec  push ebx 
005afced  push esi 
005afcee  push edi 
005afcef  xor ecx, ecx 
005afcf1  or edi, 0xffffffff 
005afcf4  cmp word ptr [0x5e0088], di 
005afcfb  mov dword ptr [ebp - 8], esp 
005afcfe  mov dword ptr [ebp - 4], 0x401e40 
005afd05  mov dword ptr [ebp - 0x14], ecx 
005afd08  mov dword ptr [ebp - 0x24], ecx 
005afd0b  je 0x5b0507 
005afd11  mov eax, dword ptr [ebp + 8] 
005afd14  movsx eax, word ptr [eax] 
005afd17  cmp eax, edi 
005afd19  je 0x5b0118 
005afd1f  cmp eax, ecx 
005afd21  jne 0x5b0507 
005afd27  mov eax, dword ptr [0x5e07e8] 
005afd2c  cmp eax, ecx 
005afd2e  mov esi, 0xb 
005afd33  jne 0x5afd4a 
005afd35  push 0x5e07e8 
005afd3a  push 0x406978 
005afd3f  call dword ptr [0x5ea460] __vbaNew2
005afd45  mov eax, dword ptr [0x5e07e8] 
005afd4a  mov edx, dword ptr [eax] 
005afd4c  sub esp, 0x10 
005afd4f  mov ecx, esp 
005afd51  mov dword ptr [ecx], esi 
005afd53  mov esi, dword ptr [ebp - 0x20] 
005afd56  mov dword ptr [ecx + 4], esi 
005afd59  mov dword ptr [ecx + 8], edi 
005afd5c  mov edi, dword ptr [ebp - 0x18] 
005afd5f  push 0x68030001 
005afd64  push eax 
005afd65  mov dword ptr [ecx + 0xc], edi 
005afd68  call dword ptr [edx + 0x33c] 
005afd6e  mov ebx, dword ptr [0x5ea358] 
005afd74  push eax 
005afd75  lea eax, [ebp - 0x14] 
005afd78  push eax 
005afd79  call ebx 
005afd7b  push eax 
005afd7c  call dword ptr [0x5ea4fc] __vbaLateIdSt
005afd82  lea ecx, [ebp - 0x14] 
005afd85  call dword ptr [0x5ea514] __vbaFreeObj
005afd8b  mov eax, dword ptr [0x5e07e8] 
005afd90  test eax, eax 
005afd92  jne 0x5afda9 
005afd94  push 0x5e07e8 
005afd99  push 0x406978 
005afd9e  call dword ptr [0x5ea460] __vbaNew2
005afda4  mov eax, dword ptr [0x5e07e8] 
005afda9  sub esp, 0x10 
005afdac  mov edx, esp 
005afdae  mov ecx, 0xb 
005afdb3  mov dword ptr [edx], ecx 
005afdb5  mov dword ptr [edx + 4], esi 
005afdb8  or ecx, 0xffffffff 
005afdbb  mov dword ptr [edx + 8], ecx 
005afdbe  mov ecx, dword ptr [eax] 
005afdc0  push 0x68030001 
005afdc5  push eax 
005afdc6  mov dword ptr [edx + 0xc], edi 
005afdc9  call dword ptr [ecx + 0x338] 
005afdcf  push eax 
005afdd0  lea edx, [ebp - 0x14] 
005afdd3  push edx 
005afdd4  call ebx 
005afdd6  push eax 
005afdd7  call dword ptr [0x5ea4fc] __vbaLateIdSt
005afddd  lea ecx, [ebp - 0x14] 
005afde0  call dword ptr [0x5ea514] __vbaFreeObj
005afde6  mov eax, dword ptr [0x5e07e8] 
005afdeb  test eax, eax 
005afded  jne 0x5afe04 
005afdef  push 0x5e07e8 
005afdf4  push 0x406978 
005afdf9  call dword ptr [0x5ea460] __vbaNew2
005afdff  mov eax, dword ptr [0x5e07e8] 
005afe04  sub esp, 0x10 
005afe07  mov edx, esp 
005afe09  mov ecx, 0xb 
005afe0e  mov dword ptr [edx], ecx 
005afe10  mov dword ptr [edx + 4], esi 
005afe13  or ecx, 0xffffffff 
005afe16  mov dword ptr [edx + 8], ecx 
005afe19  mov ecx, dword ptr [eax] 
005afe1b  push 0x68030001 
005afe20  push eax 
005afe21  mov dword ptr [edx + 0xc], edi 
005afe24  call dword ptr [ecx + 0x340] 
005afe2a  push eax 
005afe2b  lea edx, [ebp - 0x14] 
005afe2e  push edx 
005afe2f  call ebx 
005afe31  push eax 
005afe32  call dword ptr [0x5ea4fc] __vbaLateIdSt
005afe38  lea ecx, [ebp - 0x14] 
005afe3b  call dword ptr [0x5ea514] __vbaFreeObj
005afe41  mov eax, dword ptr [0x5e07e8] 
005afe46  test eax, eax 
005afe48  jne 0x5afe5f 
005afe4a  push 0x5e07e8 
005afe4f  push 0x406978 
005afe54  call dword ptr [0x5ea460] __vbaNew2
005afe5a  mov eax, dword ptr [0x5e07e8] 
005afe5f  sub esp, 0x10 
005afe62  mov edx, esp 
005afe64  mov ecx, 0xb 
005afe69  mov dword ptr [edx], ecx 
005afe6b  mov dword ptr [edx + 4], esi 
005afe6e  or ecx, 0xffffffff 
005afe71  mov dword ptr [edx + 8], ecx 
005afe74  mov ecx, dword ptr [eax] 
005afe76  push 0x68030001 
005afe7b  push eax 
005afe7c  mov dword ptr [edx + 0xc], edi 
005afe7f  call dword ptr [ecx + 0x334] 
005afe85  push eax 
005afe86  lea edx, [ebp - 0x14] 
005afe89  push edx 
005afe8a  call ebx 
005afe8c  push eax 
005afe8d  call dword ptr [0x5ea4fc] __vbaLateIdSt
005afe93  lea ecx, [ebp - 0x14] 
005afe96  call dword ptr [0x5ea514] __vbaFreeObj
005afe9c  mov eax, dword ptr [0x5e0588] 
005afea1  test eax, eax 
005afea3  jne 0x5afeba 
005afea5  push 0x5e0588 
005afeaa  push 0x4090f8 
005afeaf  call dword ptr [0x5ea460] __vbaNew2
005afeb5  mov eax, dword ptr [0x5e0588] 
005afeba  sub esp, 0x10 
005afebd  mov edx, esp 
005afebf  mov ecx, 0xb 
005afec4  mov dword ptr [edx], ecx 
005afec6  mov dword ptr [edx + 4], esi 
005afec9  or ecx, 0xffffffff 
005afecc  mov dword ptr [edx + 8], ecx 
005afecf  mov ecx, dword ptr [eax] 
005afed1  push 0x68030001 
005afed6  push eax 
005afed7  mov dword ptr [edx + 0xc], edi 
005afeda  call dword ptr [ecx + 0x350] 
005afee0  push eax 
005afee1  lea edx, [ebp - 0x14] 
005afee4  push edx 
005afee5  call ebx 
005afee7  push eax 
005afee8  call dword ptr [0x5ea4fc] __vbaLateIdSt
005afeee  lea ecx, [ebp - 0x14] 
005afef1  call dword ptr [0x5ea514] __vbaFreeObj
005afef7  mov eax, dword ptr [0x5e0588] 
005afefc  test eax, eax 
005afefe  jne 0x5aff15 
005aff00  push 0x5e0588 
005aff05  push 0x4090f8 
005aff0a  call dword ptr [0x5ea460] __vbaNew2
005aff10  mov eax, dword ptr [0x5e0588] 
005aff15  sub esp, 0x10 
005aff18  mov edx, esp 
005aff1a  mov ecx, 0xb 
005aff1f  mov dword ptr [edx], ecx 
005aff21  mov dword ptr [edx + 4], esi 
005aff24  or ecx, 0xffffffff 
005aff27  mov dword ptr [edx + 8], ecx 
005aff2a  mov ecx, dword ptr [eax] 
005aff2c  push 0x68030001 
005aff31  push eax 
005aff32  mov dword ptr [edx + 0xc], edi 
005aff35  call dword ptr [ecx + 0x354] 
005aff3b  push eax 
005aff3c  lea edx, [ebp - 0x14] 
005aff3f  push edx 
005aff40  call ebx 
005aff42  push eax 
005aff43  call dword ptr [0x5ea4fc] __vbaLateIdSt
005aff49  lea ecx, [ebp - 0x14] 
005aff4c  call dword ptr [0x5ea514] __vbaFreeObj
005aff52  mov eax, dword ptr [0x5e0010] 
005aff57  test eax, eax 
005aff59  jne 0x5aff70 
005aff5b  push 0x5e0010 
005aff60  push 0x403c38 
005aff65  call dword ptr [0x5ea460] __vbaNew2
005aff6b  mov eax, dword ptr [0x5e0010] 
005aff70  sub esp, 0x10 
005aff73  mov edx, esp 
005aff75  mov ecx, 0xb 
005aff7a  mov dword ptr [edx], ecx 
005aff7c  mov dword ptr [edx + 4], esi 
005aff7f  or ecx, 0xffffffff 
005aff82  mov dword ptr [edx + 8], ecx 
005aff85  mov ecx, dword ptr [eax] 
005aff87  push 0x68030001 
005aff8c  push eax 
005aff8d  mov dword ptr [edx + 0xc], edi 
005aff90  call dword ptr [ecx + 0x304] 
005aff96  push eax 
005aff97  lea edx, [ebp - 0x14] 
005aff9a  push edx 
005aff9b  call ebx 
005aff9d  push eax 
005aff9e  call dword ptr [0x5ea4fc] __vbaLateIdSt
005affa4  lea ecx, [ebp - 0x14] 
005affa7  call dword ptr [0x5ea514] __vbaFreeObj
005affad  mov eax, dword ptr [0x5e07fc] 
005affb2  test eax, eax 
005affb4  jne 0x5affcb 
005affb6  push 0x5e07fc 
005affbb  push 0x4074c4 
005affc0  call dword ptr [0x5ea460] __vbaNew2
005affc6  mov eax, dword ptr [0x5e07fc] 
005affcb  sub esp, 0x10 
005affce  mov edx, esp 
005affd0  mov ecx, 0xb 
005affd5  mov dword ptr [edx], ecx 
005affd7  mov dword ptr [edx + 4], esi 
005affda  or ecx, 0xffffffff 
005affdd  mov dword ptr [edx + 8], ecx 
005affe0  mov ecx, dword ptr [eax] 
005affe2  push 0x68030001 
005affe7  push eax 
005affe8  mov dword ptr [edx + 0xc], edi 
005affeb  call dword ptr [ecx + 0x338] 
005afff1  push eax 
005afff2  lea edx, [ebp - 0x14] 
005afff5  push edx 
005afff6  call ebx 
005afff8  push eax 
005afff9  call dword ptr [0x5ea4fc] __vbaLateIdSt
005affff  lea ecx, [ebp - 0x14] 
005b0002  call dword ptr [0x5ea514] __vbaFreeObj
005b0008  mov eax, dword ptr [0x5e07fc] 
005b000d  test eax, eax 
005b000f  jne 0x5b0026 
005b0011  push 0x5e07fc 
005b0016  push 0x4074c4 
005b001b  call dword ptr [0x5ea460] __vbaNew2
005b0021  mov eax, dword ptr [0x5e07fc] 
005b0026  sub esp, 0x10 
005b0029  mov edx, esp 
005b002b  mov ecx, 0xb 
005b0030  mov dword ptr [edx], ecx 
005b0032  mov dword ptr [edx + 4], esi 
005b0035  or ecx, 0xffffffff 
005b0038  mov dword ptr [edx + 8], ecx 
005b003b  mov ecx, dword ptr [eax] 
005b003d  push 0x68030001 
005b0042  push eax 
005b0043  mov dword ptr [edx + 0xc], edi 
005b0046  call dword ptr [ecx + 0x33c] 
005b004c  push eax 
005b004d  lea edx, [ebp - 0x14] 
005b0050  push edx 
005b0051  call ebx 
005b0053  push eax 
005b0054  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b005a  lea ecx, [ebp - 0x14] 
005b005d  call dword ptr [0x5ea514] __vbaFreeObj
005b0063  mov eax, dword ptr [0x5e07fc] 
005b0068  test eax, eax 
005b006a  jne 0x5b0081 
005b006c  push 0x5e07fc 
005b0071  push 0x4074c4 
005b0076  call dword ptr [0x5ea460] __vbaNew2
005b007c  mov eax, dword ptr [0x5e07fc] 
005b0081  sub esp, 0x10 
005b0084  mov edx, esp 
005b0086  mov ecx, 0xb 
005b008b  mov dword ptr [edx], ecx 
005b008d  mov dword ptr [edx + 4], esi 
005b0090  or ecx, 0xffffffff 
005b0093  mov dword ptr [edx + 8], ecx 
005b0096  mov ecx, dword ptr [eax] 
005b0098  push 0x68030001 
005b009d  push eax 
005b009e  mov dword ptr [edx + 0xc], edi 
005b00a1  call dword ptr [ecx + 0x334] 
005b00a7  push eax 
005b00a8  lea edx, [ebp - 0x14] 
005b00ab  push edx 
005b00ac  call ebx 
005b00ae  push eax 
005b00af  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b00b5  lea ecx, [ebp - 0x14] 
005b00b8  call dword ptr [0x5ea514] __vbaFreeObj
005b00be  mov eax, dword ptr [0x5e07fc] 
005b00c3  test eax, eax 
005b00c5  mov dword ptr [ebp - 0x1c], 0xffffffff 
005b00cc  mov dword ptr [ebp - 0x24], 0xb 
005b00d3  jne 0x5b00ea 
005b00d5  push 0x5e07fc 
005b00da  push 0x4074c4 
005b00df  call dword ptr [0x5ea460] __vbaNew2
005b00e5  mov eax, dword ptr [0x5e07fc] 
005b00ea  mov edx, dword ptr [ebp - 0x24] 
005b00ed  sub esp, 0x10 
005b00f0  mov ecx, esp 
005b00f2  mov dword ptr [ecx], edx 
005b00f4  mov edx, dword ptr [ebp - 0x1c] 
005b00f7  mov dword ptr [ecx + 4], esi 
005b00fa  mov dword ptr [ecx + 8], edx 
005b00fd  push 0x68030001 
005b0102  mov dword ptr [ecx + 0xc], edi 
005b0105  mov ecx, dword ptr [eax] 
005b0107  push eax 
005b0108  call dword ptr [ecx + 0x330] 
005b010e  push eax 
005b010f  lea edx, [ebp - 0x14] 
005b0112  push edx 
005b0113  jmp 0x5b04f5 
005b0118  mov eax, dword ptr [0x5e07e8] 
005b011d  xor edi, edi 
005b011f  cmp eax, ecx 
005b0121  mov esi, 0xb 
005b0126  jne 0x5b013d 
005b0128  push 0x5e07e8 
005b012d  push 0x406978 
005b0132  call dword ptr [0x5ea460] __vbaNew2
005b0138  mov eax, dword ptr [0x5e07e8] 
005b013d  mov edx, dword ptr [eax] 
005b013f  sub esp, 0x10 
005b0142  mov ecx, esp 
005b0144  mov dword ptr [ecx], esi 
005b0146  mov esi, dword ptr [ebp - 0x20] 
005b0149  mov dword ptr [ecx + 4], esi 
005b014c  mov dword ptr [ecx + 8], edi 
005b014f  mov edi, dword ptr [ebp - 0x18] 
005b0152  push 0x68030001 
005b0157  push eax 
005b0158  mov dword ptr [ecx + 0xc], edi 
005b015b  call dword ptr [edx + 0x33c] 
005b0161  mov ebx, dword ptr [0x5ea358] 
005b0167  push eax 
005b0168  lea eax, [ebp - 0x14] 
005b016b  push eax 
005b016c  call ebx 
005b016e  push eax 
005b016f  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b0175  lea ecx, [ebp - 0x14] 
005b0178  call dword ptr [0x5ea514] __vbaFreeObj
005b017e  mov eax, dword ptr [0x5e07e8] 
005b0183  test eax, eax 
005b0185  jne 0x5b019c 
005b0187  push 0x5e07e8 
005b018c  push 0x406978 
005b0191  call dword ptr [0x5ea460] __vbaNew2
005b0197  mov eax, dword ptr [0x5e07e8] 
005b019c  sub esp, 0x10 
005b019f  mov edx, esp 
005b01a1  mov ecx, 0xb 
005b01a6  mov dword ptr [edx], ecx 
005b01a8  mov dword ptr [edx + 4], esi 
005b01ab  xor ecx, ecx 
005b01ad  mov dword ptr [edx + 8], ecx 
005b01b0  mov ecx, dword ptr [eax] 
005b01b2  push 0x68030001 
005b01b7  push eax 
005b01b8  mov dword ptr [edx + 0xc], edi 
005b01bb  call dword ptr [ecx + 0x338] 
005b01c1  push eax 
005b01c2  lea edx, [ebp - 0x14] 
005b01c5  push edx 
005b01c6  call ebx 
005b01c8  push eax 
005b01c9  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b01cf  lea ecx, [ebp - 0x14] 
005b01d2  call dword ptr [0x5ea514] __vbaFreeObj
005b01d8  mov eax, dword ptr [0x5e07e8] 
005b01dd  test eax, eax 
005b01df  jne 0x5b01f6 
005b01e1  push 0x5e07e8 
005b01e6  push 0x406978 
005b01eb  call dword ptr [0x5ea460] __vbaNew2
005b01f1  mov eax, dword ptr [0x5e07e8] 
005b01f6  sub esp, 0x10 
005b01f9  mov edx, esp 
005b01fb  mov ecx, 0xb 
005b0200  mov dword ptr [edx], ecx 
005b0202  mov dword ptr [edx + 4], esi 
005b0205  xor ecx, ecx 
005b0207  mov dword ptr [edx + 8], ecx 
005b020a  mov ecx, dword ptr [eax] 
005b020c  push 0x68030001 
005b0211  push eax 
005b0212  mov dword ptr [edx + 0xc], edi 
005b0215  call dword ptr [ecx + 0x340] 
005b021b  push eax 
005b021c  lea edx, [ebp - 0x14] 
005b021f  push edx 
005b0220  call ebx 
005b0222  push eax 
005b0223  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b0229  lea ecx, [ebp - 0x14] 
005b022c  call dword ptr [0x5ea514] __vbaFreeObj
005b0232  mov eax, dword ptr [0x5e07e8] 
005b0237  test eax, eax 
005b0239  jne 0x5b0250 
005b023b  push 0x5e07e8 
005b0240  push 0x406978 
005b0245  call dword ptr [0x5ea460] __vbaNew2
005b024b  mov eax, dword ptr [0x5e07e8] 
005b0250  sub esp, 0x10 
005b0253  mov edx, esp 
005b0255  mov ecx, 0xb 
005b025a  mov dword ptr [edx], ecx 
005b025c  mov dword ptr [edx + 4], esi 
005b025f  xor ecx, ecx 
005b0261  mov dword ptr [edx + 8], ecx 
005b0264  mov ecx, dword ptr [eax] 
005b0266  push 0x68030001 
005b026b  push eax 
005b026c  mov dword ptr [edx + 0xc], edi 
005b026f  call dword ptr [ecx + 0x334] 
005b0275  push eax 
005b0276  lea edx, [ebp - 0x14] 
005b0279  push edx 
005b027a  call ebx 
005b027c  push eax 
005b027d  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b0283  lea ecx, [ebp - 0x14] 
005b0286  call dword ptr [0x5ea514] __vbaFreeObj
005b028c  mov eax, dword ptr [0x5e0588] 
005b0291  test eax, eax 
005b0293  jne 0x5b02aa 
005b0295  push 0x5e0588 
005b029a  push 0x4090f8 
005b029f  call dword ptr [0x5ea460] __vbaNew2
005b02a5  mov eax, dword ptr [0x5e0588] 
005b02aa  sub esp, 0x10 
005b02ad  mov edx, esp 
005b02af  mov ecx, 0xb 
005b02b4  mov dword ptr [edx], ecx 
005b02b6  mov dword ptr [edx + 4], esi 
005b02b9  xor ecx, ecx 
005b02bb  mov dword ptr [edx + 8], ecx 
005b02be  mov ecx, dword ptr [eax] 
005b02c0  push 0x68030001 
005b02c5  push eax 
005b02c6  mov dword ptr [edx + 0xc], edi 
005b02c9  call dword ptr [ecx + 0x350] 
005b02cf  push eax 
005b02d0  lea edx, [ebp - 0x14] 
005b02d3  push edx 
005b02d4  call ebx 
005b02d6  push eax 
005b02d7  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b02dd  lea ecx, [ebp - 0x14] 
005b02e0  call dword ptr [0x5ea514] __vbaFreeObj
005b02e6  mov eax, dword ptr [0x5e0588] 
005b02eb  test eax, eax 
005b02ed  jne 0x5b0304 
005b02ef  push 0x5e0588 
005b02f4  push 0x4090f8 
005b02f9  call dword ptr [0x5ea460] __vbaNew2
005b02ff  mov eax, dword ptr [0x5e0588] 
005b0304  sub esp, 0x10 
005b0307  mov edx, esp 
005b0309  mov ecx, 0xb 
005b030e  mov dword ptr [edx], ecx 
005b0310  mov dword ptr [edx + 4], esi 
005b0313  xor ecx, ecx 
005b0315  mov dword ptr [edx + 8], ecx 
005b0318  mov ecx, dword ptr [eax] 
005b031a  push 0x68030001 
005b031f  push eax 
005b0320  mov dword ptr [edx + 0xc], edi 
005b0323  call dword ptr [ecx + 0x354] 
005b0329  push eax 
005b032a  lea edx, [ebp - 0x14] 
005b032d  push edx 
005b032e  call ebx 
005b0330  push eax 
005b0331  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b0337  lea ecx, [ebp - 0x14] 
005b033a  call dword ptr [0x5ea514] __vbaFreeObj
005b0340  mov eax, dword ptr [0x5e0010] 
005b0345  test eax, eax 
005b0347  jne 0x5b035e 
005b0349  push 0x5e0010 
005b034e  push 0x403c38 
005b0353  call dword ptr [0x5ea460] __vbaNew2
005b0359  mov eax, dword ptr [0x5e0010] 
005b035e  sub esp, 0x10 
005b0361  mov edx, esp 
005b0363  mov ecx, 0xb 
005b0368  mov dword ptr [edx], ecx 
005b036a  mov dword ptr [edx + 4], esi 
005b036d  xor ecx, ecx 
005b036f  mov dword ptr [edx + 8], ecx 
005b0372  mov ecx, dword ptr [eax] 
005b0374  push 0x68030001 
005b0379  push eax 
005b037a  mov dword ptr [edx + 0xc], edi 
005b037d  call dword ptr [ecx + 0x304] 
005b0383  push eax 
005b0384  lea edx, [ebp - 0x14] 
005b0387  push edx 
005b0388  call ebx 
005b038a  push eax 
005b038b  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b0391  lea ecx, [ebp - 0x14] 
005b0394  call dword ptr [0x5ea514] __vbaFreeObj
005b039a  mov eax, dword ptr [0x5e07fc] 
005b039f  test eax, eax 
005b03a1  jne 0x5b03b8 
005b03a3  push 0x5e07fc 
005b03a8  push 0x4074c4 
005b03ad  call dword ptr [0x5ea460] __vbaNew2
005b03b3  mov eax, dword ptr [0x5e07fc] 
005b03b8  sub esp, 0x10 
005b03bb  mov edx, esp 
005b03bd  mov ecx, 0xb 
005b03c2  mov dword ptr [edx], ecx 
005b03c4  mov dword ptr [edx + 4], esi 
005b03c7  xor ecx, ecx 
005b03c9  mov dword ptr [edx + 8], ecx 
005b03cc  mov ecx, dword ptr [eax] 
005b03ce  push 0x68030001 
005b03d3  push eax 
005b03d4  mov dword ptr [edx + 0xc], edi 
005b03d7  call dword ptr [ecx + 0x338] 
005b03dd  push eax 
005b03de  lea edx, [ebp - 0x14] 
005b03e1  push edx 
005b03e2  call ebx 
005b03e4  push eax 
005b03e5  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b03eb  lea ecx, [ebp - 0x14] 
005b03ee  call dword ptr [0x5ea514] __vbaFreeObj
005b03f4  mov eax, dword ptr [0x5e07fc] 
005b03f9  test eax, eax 
005b03fb  jne 0x5b0412 
005b03fd  push 0x5e07fc 
005b0402  push 0x4074c4 
005b0407  call dword ptr [0x5ea460] __vbaNew2
005b040d  mov eax, dword ptr [0x5e07fc] 
005b0412  sub esp, 0x10 
005b0415  mov edx, esp 
005b0417  mov ecx, 0xb 
005b041c  mov dword ptr [edx], ecx 
005b041e  mov dword ptr [edx + 4], esi 
005b0421  xor ecx, ecx 
005b0423  mov dword ptr [edx + 8], ecx 
005b0426  mov ecx, dword ptr [eax] 
005b0428  push 0x68030001 
005b042d  push eax 
005b042e  mov dword ptr [edx + 0xc], edi 
005b0431  call dword ptr [ecx + 0x33c] 
005b0437  push eax 
005b0438  lea edx, [ebp - 0x14] 
005b043b  push edx 
005b043c  call ebx 
005b043e  push eax 
005b043f  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b0445  lea ecx, [ebp - 0x14] 
005b0448  call dword ptr [0x5ea514] __vbaFreeObj
005b044e  mov eax, dword ptr [0x5e07fc] 
005b0453  test eax, eax 
005b0455  jne 0x5b046c 
005b0457  push 0x5e07fc 
005b045c  push 0x4074c4 
005b0461  call dword ptr [0x5ea460] __vbaNew2
005b0467  mov eax, dword ptr [0x5e07fc] 
005b046c  sub esp, 0x10 
005b046f  mov edx, esp 
005b0471  mov ecx, 0xb 
005b0476  mov dword ptr [edx], ecx 
005b0478  mov dword ptr [edx + 4], esi 
005b047b  xor ecx, ecx 
005b047d  mov dword ptr [edx + 8], ecx 
005b0480  mov ecx, dword ptr [eax] 
005b0482  push 0x68030001 
005b0487  push eax 
005b0488  mov dword ptr [edx + 0xc], edi 
005b048b  call dword ptr [ecx + 0x334] 
005b0491  push eax 
005b0492  lea edx, [ebp - 0x14] 
005b0495  push edx 
005b0496  call ebx 
005b0498  push eax 
005b0499  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b049f  lea ecx, [ebp - 0x14] 
005b04a2  call dword ptr [0x5ea514] __vbaFreeObj
005b04a8  mov eax, dword ptr [0x5e07fc] 
005b04ad  test eax, eax 
005b04af  mov dword ptr [ebp - 0x24], 0xb 
005b04b6  jne 0x5b04cd 
005b04b8  push 0x5e07fc 
005b04bd  push 0x4074c4 
005b04c2  call dword ptr [0x5ea460] __vbaNew2
005b04c8  mov eax, dword ptr [0x5e07fc] 
005b04cd  mov ecx, dword ptr [ebp - 0x24] 
005b04d0  sub esp, 0x10 
005b04d3  mov edx, esp 
005b04d5  mov dword ptr [edx], ecx 
005b04d7  mov dword ptr [edx + 4], esi 
005b04da  xor ecx, ecx 
005b04dc  mov dword ptr [edx + 8], ecx 
005b04df  push 0x68030001 
005b04e4  mov dword ptr [edx + 0xc], edi 
005b04e7  mov edx, dword ptr [eax] 
005b04e9  push eax 
005b04ea  call dword ptr [edx + 0x330] 
005b04f0  push eax 
005b04f1  lea eax, [ebp - 0x14] 
005b04f4  push eax 
005b04f5  call ebx 
005b04f7  push eax 
005b04f8  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b04fe  lea ecx, [ebp - 0x14] 
005b0501  call dword ptr [0x5ea514] __vbaFreeObj
005b0507  push 0x5b0519 
005b050c  jmp 0x5b0518 
005b050e  lea ecx, [ebp - 0x14] 
005b0511  call dword ptr [0x5ea514] __vbaFreeObj
005b0517  ret  
005b0518  ret  
005b0519  mov ecx, dword ptr [ebp - 0x10] 
005b051c  pop edi 
005b051d  pop esi 
005b051e  mov dword ptr fs:[0], ecx 
005b0525  pop ebx 
005b0526  mov esp, ebp 
005b0528  pop ebp 
005b0529  ret 4 
005b052c  nop  
005b052d  nop  
005b052e  nop  
005b052f  nop  
