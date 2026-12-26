005bdcf0  push ebp 
005bdcf1  mov ebp, esp 
005bdcf3  sub esp, 0xc 
005bdcf6  push 0x402376 
005bdcfb  mov eax, dword ptr fs:[0] 
005bdd01  push eax 
005bdd02  mov dword ptr fs:[0], esp 
005bdd09  sub esp, 0xac 
005bdd0f  mov eax, dword ptr [ebp + 0xc] 
005bdd12  mov edx, dword ptr [eax] 
005bdd14  push ebx 
005bdd15  xor ebx, ebx 
005bdd17  push esi 
005bdd18  push edi 
005bdd19  mov edi, dword ptr [0x5ea474] 
005bdd1f  lea ecx, [ebp - 0xb8] 
005bdd25  mov dword ptr [ebp - 0xc], esp 
005bdd28  mov dword ptr [ebp - 8], 0x401f68 
005bdd2f  mov dword ptr [ebp - 0x24], ebx 
005bdd32  mov dword ptr [ebp - 0x28], ebx 
005bdd35  mov dword ptr [ebp - 0x2c], ebx 
005bdd38  mov dword ptr [ebp - 0x30], ebx 
005bdd3b  mov dword ptr [ebp - 0x40], ebx 
005bdd3e  mov dword ptr [ebp - 0x50], ebx 
005bdd41  mov dword ptr [ebp - 0x60], ebx 
005bdd44  mov dword ptr [ebp - 0x70], ebx 
005bdd47  mov dword ptr [ebp - 0x80], ebx 
005bdd4a  mov dword ptr [ebp - 0x90], ebx 
005bdd50  mov dword ptr [ebp - 0xa0], ebx 
005bdd56  mov dword ptr [ebp - 0xa4], ebx 
005bdd5c  mov dword ptr [ebp - 0xb8], ebx 
005bdd62  call edi 
005bdd64  mov ecx, dword ptr [ebp - 0xb8] 
005bdd6a  mov esi, dword ptr [0x5ea3bc] 
005bdd70  push ecx 
005bdd71  push 0x410c10 
005bdd76  call esi 
005bdd78  test eax, eax 
005bdd7a  jne 0x5be576 
005bdd80  cmp dword ptr [0x5e0588], ebx 
005bdd86  mov dword ptr [ebp - 0x78], 0x4123e0 
005bdd8d  mov dword ptr [ebp - 0x80], 0x8008 
005bdd94  jne 0x5bdda6 
005bdd96  push 0x5e0588 
005bdd9b  push 0x4090f8 
005bdda0  call dword ptr [0x5ea460] __vbaNew2
005bdda6  mov esi, dword ptr [0x5e0588] 
005bddac  mov edx, dword ptr [esi] 
005bddae  lea eax, [ebp - 0x50] 
005bddb1  push eax 
005bddb2  push esi 
005bddb3  call dword ptr [edx + 0x710] 
005bddb9  cmp eax, ebx 
005bddbb  jge 0x5bddcf 
005bddbd  push 0x710 
005bddc2  push 0x40cc9c 
005bddc7  push esi 
005bddc8  push eax 
005bddc9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bddcf  mov esi, dword ptr [0x5ea4a8] 
005bddd5  push 0x5e014c 
005bddda  lea ecx, [ebp - 0x80] 
005bdddd  push ecx 
005bddde  lea edx, [ebp - 0x40] 
005bdde1  push edx 
005bdde2  mov dword ptr [ebp - 0x88], ebx 
005bdde8  mov dword ptr [ebp - 0x90], 0x800b 
005bddf2  call esi 
005bddf4  push eax 
005bddf5  lea eax, [ebp - 0x50] 
005bddf8  push eax 
005bddf9  lea ecx, [ebp - 0x90] 
005bddff  push ecx 
005bde00  lea edx, [ebp - 0x60] 
005bde03  push edx 
005bde04  call esi 
005bde06  push eax 
005bde07  lea eax, [ebp - 0x70] 
005bde0a  push eax 
005bde0b  call dword ptr [0x5ea408] __vbaVarAnd
005bde11  push eax 
005bde12  call dword ptr [0x5ea38c] __vbaBoolVarNull
005bde18  lea ecx, [ebp - 0x50] 
005bde1b  mov di, ax 
005bde1e  call dword ptr [0x5ea2d8] __vbaFreeVar
005bde24  cmp di, bx 
005bde27  je 0x5be17f 
005bde2d  mov eax, 8 
005bde32  mov dword ptr [ebp - 0x80], eax 
005bde35  mov dword ptr [ebp - 0x90], eax 
005bde3b  mov eax, dword ptr [0x5e0588] 
005bde40  cmp eax, ebx 
005bde42  mov dword ptr [ebp - 0x78], 0x40e8c4 
005bde49  mov dword ptr [ebp - 0x88], 0x410c44 
005bde53  jne 0x5bde6a 
005bde55  push 0x5e0588 
005bde5a  push 0x4090f8 
005bde5f  call dword ptr [0x5ea460] __vbaNew2
005bde65  mov eax, dword ptr [0x5e0588] 
005bde6a  mov edx, dword ptr [ebp - 0x80] 
005bde6d  sub esp, 0x10 
005bde70  mov ecx, esp 
005bde72  mov dword ptr [ecx], edx 
005bde74  mov edx, dword ptr [ebp - 0x7c] 
005bde77  mov dword ptr [ecx + 4], edx 
005bde7a  mov edx, dword ptr [ebp - 0x78] 
005bde7d  mov dword ptr [ecx + 8], edx 
005bde80  mov edx, dword ptr [ebp - 0x74] 
005bde83  mov dword ptr [ecx + 0xc], edx 
005bde86  mov edx, dword ptr [ebp - 0x90] 
005bde8c  sub esp, 0x10 
005bde8f  mov ecx, esp 
005bde91  mov dword ptr [ecx], edx 
005bde93  mov edx, dword ptr [ebp - 0x8c] 
005bde99  mov dword ptr [ecx + 4], edx 
005bde9c  mov edx, dword ptr [ebp - 0x88] 
005bdea2  mov dword ptr [ecx + 8], edx 
005bdea5  mov edx, dword ptr [ebp - 0x84] 
005bdeab  push 2 
005bdead  push 0x1c 
005bdeaf  mov dword ptr [ecx + 0xc], edx 
005bdeb2  mov ecx, dword ptr [eax] 
005bdeb4  push eax 
005bdeb5  call dword ptr [ecx + 0x34c] 
005bdebb  mov ebx, dword ptr [0x5ea358] 
005bdec1  push eax 
005bdec2  lea edx, [ebp - 0x2c] 
005bdec5  push edx 
005bdec6  call ebx 
005bdec8  push eax 
005bdec9  lea eax, [ebp - 0x40] 
005bdecc  push eax 
005bdecd  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bded3  add esp, 0x30 
005bded6  push eax 
005bded7  call dword ptr [0x5ea4a0] __vbaI4Var
005bdedd  mov edi, dword ptr [0x5ea514] 
005bdee3  mov esi, eax 
005bdee5  neg esi 
005bdee7  sbb esi, esi 
005bdee9  inc esi 
005bdeea  lea ecx, [ebp - 0x2c] 
005bdeed  neg esi 
005bdeef  call edi 
005bdef1  lea ecx, [ebp - 0x40] 
005bdef4  call dword ptr [0x5ea2d8] __vbaFreeVar
005bdefa  test si, si 
005bdefd  je 0x5be177 
005bdf03  lea ecx, [ebp - 0xa4] 
005bdf09  push ecx 
005bdf0a  mov dword ptr [ebp - 0xa4], 0xffffffff 
005bdf14  call 0x5b20f0 
005bdf19  mov edx, 0x41019c 
005bdf1e  lea ecx, [ebp - 0x28] 
005bdf21  call dword ptr [0x5ea474] __vbaStrCopy
005bdf27  lea edx, [ebp - 0x28] 
005bdf2a  push edx 
005bdf2b  call 0x5b50f0 
005bdf30  lea ecx, [ebp - 0x28] 
005bdf33  call dword ptr [0x5ea510] __vbaFreeStr
005bdf39  lea edx, [ebp - 0x80] 
005bdf3c  mov ecx, 0x5e063c 
005bdf41  mov dword ptr [ebp - 0x78], 0 
005bdf48  mov dword ptr [ebp - 0x80], 2 
005bdf4f  call dword ptr [0x5ea2cc] __vbaVarMove
005bdf55  mov eax, dword ptr [0x5e05b0] 
005bdf5a  test eax, eax 
005bdf5c  jne 0x5bdf73 
005bdf5e  push 0x5e05b0 
005bdf63  push 0x40802c 
005bdf68  call dword ptr [0x5ea460] __vbaNew2
005bdf6e  mov eax, dword ptr [0x5e05b0] 
005bdf73  mov ecx, dword ptr [eax] 
005bdf75  push eax 
005bdf76  call dword ptr [ecx + 0x348] 
005bdf7c  push eax 
005bdf7d  lea edx, [ebp - 0x2c] 
005bdf80  push edx 
005bdf81  call ebx 
005bdf83  mov ecx, dword ptr [0x5e00b0] 
005bdf89  mov esi, eax 
005bdf8b  mov eax, dword ptr [esi] 
005bdf8d  push ecx 
005bdf8e  push esi 
005bdf8f  call dword ptr [eax + 0xac] 
005bdf95  test eax, eax 
005bdf97  jge 0x5bdfab 
005bdf99  push 0xac 
005bdf9e  push 0x40f0ec 
005bdfa3  push esi 
005bdfa4  push eax 
005bdfa5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bdfab  lea ecx, [ebp - 0x2c] 
005bdfae  call edi 
005bdfb0  mov eax, 8 
005bdfb5  mov dword ptr [ebp - 0x80], eax 
005bdfb8  mov dword ptr [ebp - 0x90], eax 
005bdfbe  mov eax, dword ptr [0x5e0588] 
005bdfc3  test eax, eax 
005bdfc5  mov dword ptr [ebp - 0x78], 0x40e8c4 
005bdfcc  mov dword ptr [ebp - 0x88], 0x4123f8 
005bdfd6  mov esi, 0x5e00b0 
005bdfdb  jne 0x5bdff2 
005bdfdd  push 0x5e0588 
005bdfe2  push 0x4090f8 
005bdfe7  call dword ptr [0x5ea460] __vbaNew2
005bdfed  mov eax, dword ptr [0x5e0588] 
005bdff2  mov ecx, dword ptr [ebp - 0x80] 
005bdff5  sub esp, 0x10 
005bdff8  mov edx, esp 
005bdffa  mov dword ptr [edx], ecx 
005bdffc  mov ecx, dword ptr [ebp - 0x7c] 
005bdfff  mov dword ptr [edx + 4], ecx 
005be002  mov ecx, dword ptr [ebp - 0x78] 
005be005  mov dword ptr [edx + 8], ecx 
005be008  mov ecx, dword ptr [ebp - 0x74] 
005be00b  mov dword ptr [edx + 0xc], ecx 
005be00e  mov ecx, dword ptr [ebp - 0x90] 
005be014  sub esp, 0x10 
005be017  mov edx, esp 
005be019  mov dword ptr [edx], ecx 
005be01b  mov ecx, dword ptr [ebp - 0x8c] 
005be021  mov dword ptr [edx + 4], ecx 
005be024  mov ecx, dword ptr [ebp - 0x88] 
005be02a  mov dword ptr [edx + 8], ecx 
005be02d  mov ecx, dword ptr [ebp - 0x84] 
005be033  mov dword ptr [edx + 0xc], ecx 
005be036  sub esp, 0x10 
005be039  mov edx, esp 
005be03b  mov ecx, 0x4008 
005be040  mov dword ptr [edx], ecx 
005be042  mov ecx, dword ptr [ebp - 0x9c] 
005be048  mov dword ptr [edx + 4], ecx 
005be04b  mov dword ptr [edx + 8], esi 
005be04e  mov esi, dword ptr [ebp - 0x94] 
005be054  push 3 
005be056  push 0x21 
005be058  mov dword ptr [edx + 0xc], esi 
005be05b  mov edx, dword ptr [eax] 
005be05d  push eax 
005be05e  call dword ptr [edx + 0x34c] 
005be064  push eax 
005be065  lea eax, [ebp - 0x2c] 
005be068  push eax 
005be069  call ebx 
005be06b  push eax 
005be06c  call dword ptr [0x5ea2e4] __vbaLateIdCall
005be072  add esp, 0x3c 
005be075  lea ecx, [ebp - 0x2c] 
005be078  call edi 
005be07a  mov cx, word ptr [0x5e06e0] 
005be081  mov word ptr [ebp - 0x78], cx 
005be085  lea edx, [ebp - 0x80] 
005be088  mov ecx, 0x5e06e4 
005be08d  mov dword ptr [ebp - 0x80], 2 
005be094  call dword ptr [0x5ea2cc] __vbaVarMove
005be09a  mov eax, 2 
005be09f  mov dword ptr [0x5e0728], eax 
005be0a4  mov dword ptr [ebp - 0x98], eax 
005be0aa  mov eax, dword ptr [0x5e0588] 
005be0af  test eax, eax 
005be0b1  mov ecx, 8 
005be0b6  mov dword ptr [ebp - 0x78], 0x40e8c4 
005be0bd  mov dword ptr [ebp - 0x80], ecx 
005be0c0  mov dword ptr [ebp - 0x88], 0x410c44 
005be0ca  mov dword ptr [ebp - 0x90], ecx 
005be0d0  jne 0x5be0e7 
005be0d2  push 0x5e0588 
005be0d7  push 0x4090f8 
005be0dc  call dword ptr [0x5ea460] __vbaNew2
005be0e2  mov eax, dword ptr [0x5e0588] 
005be0e7  mov ecx, dword ptr [ebp - 0x80] 
005be0ea  sub esp, 0x10 
005be0ed  mov edx, esp 
005be0ef  mov dword ptr [edx], ecx 
005be0f1  mov ecx, dword ptr [ebp - 0x7c] 
005be0f4  mov dword ptr [edx + 4], ecx 
005be0f7  mov ecx, dword ptr [ebp - 0x78] 
005be0fa  mov dword ptr [edx + 8], ecx 
005be0fd  mov ecx, dword ptr [ebp - 0x74] 
005be100  mov dword ptr [edx + 0xc], ecx 
005be103  mov ecx, dword ptr [ebp - 0x90] 
005be109  sub esp, 0x10 
005be10c  mov edx, esp 
005be10e  mov dword ptr [edx], ecx 
005be110  mov ecx, dword ptr [ebp - 0x8c] 
005be116  mov dword ptr [edx + 4], ecx 
005be119  mov ecx, dword ptr [ebp - 0x88] 
005be11f  mov dword ptr [edx + 8], ecx 
005be122  mov ecx, dword ptr [ebp - 0x84] 
005be128  mov dword ptr [edx + 0xc], ecx 
005be12b  sub esp, 0x10 
005be12e  mov edx, esp 
005be130  mov ecx, 3 
005be135  mov dword ptr [edx], ecx 
005be137  mov ecx, dword ptr [ebp - 0x9c] 
005be13d  mov dword ptr [edx + 4], ecx 
005be140  mov ecx, dword ptr [ebp - 0x98] 
005be146  push 3 
005be148  mov dword ptr [edx + 8], ecx 
005be14b  push 0x1d 
005be14d  mov dword ptr [edx + 0xc], esi 
005be150  mov edx, dword ptr [eax] 
005be152  push eax 
005be153  call dword ptr [edx + 0x34c] 
005be159  push eax 
005be15a  lea eax, [ebp - 0x2c] 
005be15d  push eax 
005be15e  call ebx 
005be160  push eax 
005be161  call dword ptr [0x5ea2e4] __vbaLateIdCall
005be167  add esp, 0x3c 
005be16a  lea ecx, [ebp - 0x2c] 
005be16d  call edi 
005be16f  mov esi, dword ptr [0x5ea4a8] 
005be175  jmp 0x5be18b 
005be177  mov esi, dword ptr [0x5ea4a8] 
005be17d  jmp 0x5be18b 
005be17f  mov ebx, dword ptr [0x5ea358] 
005be185  mov edi, dword ptr [0x5ea514] 
005be18b  mov eax, dword ptr [0x5e0588] 
005be190  test eax, eax 
005be192  mov dword ptr [ebp - 0x78], 0x410938 
005be199  mov dword ptr [ebp - 0x80], 0x8008 
005be1a0  jne 0x5be1b2 
005be1a2  push 0x5e0588 
005be1a7  push 0x4090f8 
005be1ac  call dword ptr [0x5ea460] __vbaNew2
005be1b2  mov eax, dword ptr [0x5e0588] 
005be1b7  mov ecx, dword ptr [eax] 
005be1b9  lea edx, [ebp - 0x50] 
005be1bc  push edx 
005be1bd  push eax 
005be1be  mov dword ptr [ebp - 0xa8], eax 
005be1c4  call dword ptr [ecx + 0x710] 
005be1ca  test eax, eax 
005be1cc  jge 0x5be1e6 
005be1ce  mov ecx, dword ptr [ebp - 0xa8] 
005be1d4  push 0x710 
005be1d9  push 0x40cc9c 
005be1de  push ecx 
005be1df  push eax 
005be1e0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005be1e6  push 0x5e014c 
005be1eb  lea edx, [ebp - 0x80] 
005be1ee  push edx 
005be1ef  lea eax, [ebp - 0x40] 
005be1f2  push eax 
005be1f3  mov dword ptr [ebp - 0x88], 0 
005be1fd  mov dword ptr [ebp - 0x90], 0x800b 
005be207  call esi 
005be209  push eax 
005be20a  lea ecx, [ebp - 0x50] 
005be20d  push ecx 
005be20e  lea edx, [ebp - 0x90] 
005be214  push edx 
005be215  lea eax, [ebp - 0x60] 
005be218  push eax 
005be219  call esi 
005be21b  push eax 
005be21c  lea ecx, [ebp - 0x70] 
005be21f  push ecx 
005be220  call dword ptr [0x5ea408] __vbaVarAnd
005be226  push eax 
005be227  call dword ptr [0x5ea38c] __vbaBoolVarNull
005be22d  lea ecx, [ebp - 0x50] 
005be230  mov si, ax 
005be233  call dword ptr [0x5ea2d8] __vbaFreeVar
005be239  test si, si 
005be23c  je 0x5beb40 
005be242  mov eax, 8 
005be247  mov dword ptr [ebp - 0x80], eax 
005be24a  mov dword ptr [ebp - 0x90], eax 
005be250  mov eax, dword ptr [0x5e0588] 
005be255  test eax, eax 
005be257  mov dword ptr [ebp - 0x78], 0x40e8c4 
005be25e  mov dword ptr [ebp - 0x88], 0x410c44 
005be268  jne 0x5be27f 
005be26a  push 0x5e0588 
005be26f  push 0x4090f8 
005be274  call dword ptr [0x5ea460] __vbaNew2
005be27a  mov eax, dword ptr [0x5e0588] 
005be27f  mov ecx, dword ptr [ebp - 0x80] 
005be282  sub esp, 0x10 
005be285  mov edx, esp 
005be287  mov dword ptr [edx], ecx 
005be289  mov ecx, dword ptr [ebp - 0x7c] 
005be28c  mov dword ptr [edx + 4], ecx 
005be28f  mov ecx, dword ptr [ebp - 0x78] 
005be292  mov dword ptr [edx + 8], ecx 
005be295  mov ecx, dword ptr [ebp - 0x74] 
005be298  mov dword ptr [edx + 0xc], ecx 
005be29b  mov ecx, dword ptr [ebp - 0x90] 
005be2a1  sub esp, 0x10 
005be2a4  mov edx, esp 
005be2a6  mov dword ptr [edx], ecx 
005be2a8  mov ecx, dword ptr [ebp - 0x8c] 
005be2ae  mov dword ptr [edx + 4], ecx 
005be2b1  mov ecx, dword ptr [ebp - 0x88] 
005be2b7  mov dword ptr [edx + 8], ecx 
005be2ba  mov ecx, dword ptr [ebp - 0x84] 
005be2c0  push 2 
005be2c2  push 0x1c 
005be2c4  mov dword ptr [edx + 0xc], ecx 
005be2c7  mov edx, dword ptr [eax] 
005be2c9  push eax 
005be2ca  call dword ptr [edx + 0x34c] 
005be2d0  push eax 
005be2d1  lea eax, [ebp - 0x2c] 
005be2d4  push eax 
005be2d5  call ebx 
005be2d7  push eax 
005be2d8  lea ecx, [ebp - 0x40] 
005be2db  push ecx 
005be2dc  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005be2e2  add esp, 0x30 
005be2e5  push eax 
005be2e6  call dword ptr [0x5ea4a0] __vbaI4Var
005be2ec  mov esi, eax 
005be2ee  neg esi 
005be2f0  sbb esi, esi 
005be2f2  inc esi 
005be2f3  lea ecx, [ebp - 0x2c] 
005be2f6  neg esi 
005be2f8  call edi 
005be2fa  lea ecx, [ebp - 0x40] 
005be2fd  call dword ptr [0x5ea2d8] __vbaFreeVar
005be303  test si, si 
005be306  je 0x5beb40 
005be30c  lea edx, [ebp - 0xa4] 
005be312  push edx 
005be313  mov dword ptr [ebp - 0xa4], 0xffffffff 
005be31d  call 0x5b20f0 
005be322  mov edx, 0x41019c 
005be327  lea ecx, [ebp - 0x28] 
005be32a  call dword ptr [0x5ea474] __vbaStrCopy
005be330  lea eax, [ebp - 0x28] 
005be333  push eax 
005be334  call 0x5b50f0 
005be339  lea ecx, [ebp - 0x28] 
005be33c  call dword ptr [0x5ea510] __vbaFreeStr
005be342  lea edx, [ebp - 0x80] 
005be345  mov ecx, 0x5e063c 
005be34a  mov dword ptr [ebp - 0x78], 0 
005be351  mov dword ptr [ebp - 0x80], 2 
005be358  call dword ptr [0x5ea2cc] __vbaVarMove
005be35e  mov eax, dword ptr [0x5e05b0] 
005be363  test eax, eax 
005be365  jne 0x5be37c 
005be367  push 0x5e05b0 
005be36c  push 0x40802c 
005be371  call dword ptr [0x5ea460] __vbaNew2
005be377  mov eax, dword ptr [0x5e05b0] 
005be37c  mov ecx, dword ptr [eax] 
005be37e  push eax 
005be37f  call dword ptr [ecx + 0x348] 
005be385  push eax 
005be386  lea edx, [ebp - 0x2c] 
005be389  push edx 
005be38a  call ebx 
005be38c  mov ecx, dword ptr [0x5e00ac] 
005be392  mov esi, eax 
005be394  mov eax, dword ptr [esi] 
005be396  push ecx 
005be397  push esi 
005be398  call dword ptr [eax + 0xac] 
005be39e  test eax, eax 
005be3a0  jge 0x5be3b4 
005be3a2  push 0xac 
005be3a7  push 0x40f0ec 
005be3ac  push esi 
005be3ad  push eax 
005be3ae  call dword ptr [0x5ea324] __vbaHresultCheckObj
005be3b4  lea ecx, [ebp - 0x2c] 
005be3b7  call edi 
005be3b9  mov eax, 8 
005be3be  mov dword ptr [ebp - 0x80], eax 
005be3c1  mov dword ptr [ebp - 0x90], eax 
005be3c7  mov eax, dword ptr [0x5e0588] 
005be3cc  test eax, eax 
005be3ce  mov dword ptr [ebp - 0x78], 0x40e8c4 
005be3d5  mov dword ptr [ebp - 0x88], 0x4123f8 
005be3df  mov esi, 0x5e00ac 
005be3e4  jne 0x5be3fb 
005be3e6  push 0x5e0588 
005be3eb  push 0x4090f8 
005be3f0  call dword ptr [0x5ea460] __vbaNew2
005be3f6  mov eax, dword ptr [0x5e0588] 
005be3fb  mov ecx, dword ptr [ebp - 0x80] 
005be3fe  sub esp, 0x10 
005be401  mov edx, esp 
005be403  mov dword ptr [edx], ecx 
005be405  mov ecx, dword ptr [ebp - 0x7c] 
005be408  mov dword ptr [edx + 4], ecx 
005be40b  mov ecx, dword ptr [ebp - 0x78] 
005be40e  mov dword ptr [edx + 8], ecx 
005be411  mov ecx, dword ptr [ebp - 0x74] 
005be414  mov dword ptr [edx + 0xc], ecx 
005be417  mov ecx, dword ptr [ebp - 0x90] 
005be41d  sub esp, 0x10 
005be420  mov edx, esp 
005be422  mov dword ptr [edx], ecx 
005be424  mov ecx, dword ptr [ebp - 0x8c] 
005be42a  mov dword ptr [edx + 4], ecx 
005be42d  mov ecx, dword ptr [ebp - 0x88] 
005be433  mov dword ptr [edx + 8], ecx 
005be436  mov ecx, dword ptr [ebp - 0x84] 
005be43c  mov dword ptr [edx + 0xc], ecx 
005be43f  sub esp, 0x10 
005be442  mov edx, esp 
005be444  mov ecx, 0x4008 
005be449  mov dword ptr [edx], ecx 
005be44b  mov ecx, dword ptr [ebp - 0x9c] 
005be451  mov dword ptr [edx + 4], ecx 
005be454  mov ecx, dword ptr [ebp - 0x94] 
005be45a  push 3 
005be45c  mov dword ptr [edx + 8], esi 
005be45f  push 0x21 
005be461  mov dword ptr [edx + 0xc], ecx 
005be464  mov edx, dword ptr [eax] 
005be466  push eax 
005be467  call dword ptr [edx + 0x34c] 
005be46d  push eax 
005be46e  lea eax, [ebp - 0x2c] 
005be471  push eax 
005be472  call ebx 
005be474  push eax 
005be475  call dword ptr [0x5ea2e4] __vbaLateIdCall
005be47b  add esp, 0x3c 
005be47e  lea ecx, [ebp - 0x2c] 
005be481  call edi 
005be483  mov edx, 0x5e06d0 
005be488  mov ecx, 0x5e06e4 
005be48d  call dword ptr [0x5ea4d0] __vbaVarCopy
005be493  mov eax, 8 
005be498  mov dword ptr [ebp - 0x80], eax 
005be49b  mov dword ptr [ebp - 0x90], eax 
005be4a1  mov eax, dword ptr [0x5e0588] 
005be4a6  test eax, eax 
005be4a8  mov esi, 1 
005be4ad  mov dword ptr [0x5e0728], esi 
005be4b3  mov dword ptr [ebp - 0x78], 0x40e8c4 
005be4ba  mov dword ptr [ebp - 0x88], 0x410c44 
005be4c4  jne 0x5be4db 
005be4c6  push 0x5e0588 
005be4cb  push 0x4090f8 
005be4d0  call dword ptr [0x5ea460] __vbaNew2
005be4d6  mov eax, dword ptr [0x5e0588] 
005be4db  mov edx, dword ptr [ebp - 0x80] 
005be4de  sub esp, 0x10 
005be4e1  mov ecx, esp 
005be4e3  mov dword ptr [ecx], edx 
005be4e5  mov edx, dword ptr [ebp - 0x7c] 
005be4e8  mov dword ptr [ecx + 4], edx 
005be4eb  mov edx, dword ptr [ebp - 0x78] 
005be4ee  mov dword ptr [ecx + 8], edx 
005be4f1  mov edx, dword ptr [ebp - 0x74] 
005be4f4  mov dword ptr [ecx + 0xc], edx 
005be4f7  mov edx, dword ptr [ebp - 0x90] 
005be4fd  sub esp, 0x10 
005be500  mov ecx, esp 
005be502  mov dword ptr [ecx], edx 
005be504  mov edx, dword ptr [ebp - 0x8c] 
005be50a  mov dword ptr [ecx + 4], edx 
005be50d  mov edx, dword ptr [ebp - 0x88] 
005be513  mov dword ptr [ecx + 8], edx 
005be516  mov edx, dword ptr [ebp - 0x84] 
005be51c  mov dword ptr [ecx + 0xc], edx 
005be51f  sub esp, 0x10 
005be522  mov edx, esp 
005be524  mov ecx, 3 
005be529  mov dword ptr [edx], ecx 
005be52b  mov ecx, dword ptr [ebp - 0x9c] 
005be531  mov dword ptr [edx + 4], ecx 
005be534  mov ecx, dword ptr [ebp - 0x94] 
005be53a  push 3 
005be53c  mov dword ptr [edx + 8], esi 
005be53f  push 0x1d 
005be541  mov dword ptr [edx + 0xc], ecx 
005be544  mov edx, dword ptr [eax] 
005be546  push eax 
005be547  call dword ptr [edx + 0x34c] 
005be54d  push eax 
005be54e  lea eax, [ebp - 0x2c] 
005be551  push eax 
005be552  call ebx 
005be554  push eax 
005be555  call dword ptr [0x5ea2e4] __vbaLateIdCall
005be55b  add esp, 0x3c 
005be55e  lea ecx, [ebp - 0x2c] 
005be561  call edi 
005be563  mov word ptr [0x5e0072], 0xffff 
005be56c  push 0x5beb9b 
005be571  jmp 0x5beb8e 
005be576  mov ecx, dword ptr [ebp - 0xb8] 
005be57c  push ecx 
005be57d  push 0x410c28 
005be582  call esi 
005be584  test eax, eax 
005be586  jne 0x5beb40 
005be58c  push 0x5e063c 
005be591  lea edx, [ebp - 0x80] 
005be594  push edx 
005be595  mov dword ptr [ebp - 0x78], 1 
005be59c  mov dword ptr [ebp - 0x80], 0x8002 
005be5a3  call dword ptr [0x5ea3c0] __vbaVarTstEq
005be5a9  test ax, ax 
005be5ac  je 0x5be86a 
005be5b2  lea edx, [ebp - 0x80] 
005be5b5  mov ecx, 0x5e063c 
005be5ba  mov dword ptr [ebp - 0x78], ebx 
005be5bd  mov dword ptr [ebp - 0x80], 2 
005be5c4  call dword ptr [0x5ea2cc] __vbaVarMove
005be5ca  mov edx, 0x40d580 
005be5cf  lea ecx, [ebp - 0x28] 
005be5d2  call edi 
005be5d4  lea eax, [ebp - 0x28] 
005be5d7  push eax 
005be5d8  call 0x5b50f0 
005be5dd  lea ecx, [ebp - 0x28] 
005be5e0  call dword ptr [0x5ea510] __vbaFreeStr
005be5e6  mov eax, dword ptr [0x5e0614] 
005be5eb  cmp eax, ebx 
005be5ed  jne 0x5be604 
005be5ef  push 0x5e0614 
005be5f4  push 0x4039a8 
005be5f9  call dword ptr [0x5ea460] __vbaNew2
005be5ff  mov eax, dword ptr [0x5e0614] 
005be604  mov ecx, dword ptr [eax] 
005be606  push eax 
005be607  call dword ptr [ecx + 0x2fc] 
005be60d  push eax 
005be60e  lea edx, [ebp - 0x2c] 
005be611  push edx 
005be612  call dword ptr [0x5ea358] __vbaObjSet
005be618  mov edi, eax 
005be61a  cmp dword ptr [0x5e136c], ebx 
005be620  jne 0x5be632 
005be622  push 0x5e136c 
005be627  push 0x40c8e8 
005be62c  call dword ptr [0x5ea460] __vbaNew2
005be632  mov esi, dword ptr [0x5e136c] 
005be638  mov eax, dword ptr [esi] 
005be63a  lea ecx, [ebp - 0x28] 
005be63d  push ecx 
005be63e  push 0x71 
005be640  push esi 
005be641  call dword ptr [eax + 0x30] 
005be644  cmp eax, ebx 
005be646  jge 0x5be65b 
005be648  mov ebx, dword ptr [0x5ea324] 
005be64e  push 0x30 
005be650  push 0x40c8d8 
005be655  push esi 
005be656  push eax 
005be657  call ebx 
005be659  jmp 0x5be661 
005be65b  mov ebx, dword ptr [0x5ea324] 
005be661  mov eax, dword ptr [ebp - 0x28] 
005be664  mov edx, dword ptr [edi] 
005be666  push eax 
005be667  push edi 
005be668  call dword ptr [edx + 0x54] 
005be66b  test eax, eax 
005be66d  jge 0x5be67a 
005be66f  push 0x54 
005be671  push 0x40dec4 
005be676  push edi 
005be677  push eax 
005be678  call ebx 
005be67a  lea ecx, [ebp - 0x28] 
005be67d  call dword ptr [0x5ea510] __vbaFreeStr
005be683  lea ecx, [ebp - 0x2c] 
005be686  call dword ptr [0x5ea514] __vbaFreeObj
005be68c  mov eax, dword ptr [0x5e0614] 
005be691  test eax, eax 
005be693  jne 0x5be6a9 
005be695  mov edi, dword ptr [0x5ea460] 
005be69b  push 0x5e0614 
005be6a0  push 0x4039a8 
005be6a5  call edi 
005be6a7  jmp 0x5be6af 
005be6a9  mov edi, dword ptr [0x5ea460] 
005be6af  mov esi, dword ptr [0x5e0614] 
005be6b5  mov ecx, dword ptr [esi] 
005be6b7  push 0x40f100 
005be6bc  push esi 
005be6bd  call dword ptr [ecx + 0x1c4] 
005be6c3  test eax, eax 
005be6c5  jge 0x5be6d5 
005be6c7  push 0x1c4 
005be6cc  push 0x40e15c 
005be6d1  push esi 
005be6d2  push eax 
005be6d3  call ebx 
005be6d5  mov eax, dword ptr [0x5e0614] 
005be6da  test eax, eax 
005be6dc  jne 0x5be6ef 
005be6de  push 0x5e0614 
005be6e3  push 0x4039a8 
005be6e8  call edi 
005be6ea  mov eax, dword ptr [0x5e0614] 
005be6ef  mov edx, dword ptr [eax] 
005be6f1  push eax 
005be6f2  call dword ptr [edx + 0x300] 
005be6f8  push eax 
005be6f9  lea eax, [ebp - 0x2c] 
005be6fc  push eax 
005be6fd  call dword ptr [0x5ea358] __vbaObjSet
005be703  lea edx, [ebp - 0x30] 
005be706  push edx 
005be707  mov esi, eax 
005be709  mov ecx, dword ptr [esi] 
005be70b  push 0 
005be70d  push esi 
005be70e  call dword ptr [ecx + 0x40] 
005be711  test eax, eax 
005be713  jge 0x5be720 
005be715  push 0x40 
005be717  push 0x40dadc 
005be71c  push esi 
005be71d  push eax 
005be71e  call ebx 
005be720  mov eax, dword ptr [ebp - 0x30] 
005be723  mov ecx, dword ptr [eax] 
005be725  push -1 
005be727  push eax 
005be728  mov esi, eax 
005be72a  call dword ptr [ecx + 0x8c] 
005be730  test eax, eax 
005be732  jge 0x5be742 
005be734  push 0x8c 
005be739  push 0x40c980 
005be73e  push esi 
005be73f  push eax 
005be740  call ebx 
005be742  lea edx, [ebp - 0x30] 
005be745  push edx 
005be746  lea eax, [ebp - 0x2c] 
005be749  push eax 
005be74a  push 2 
005be74c  call dword ptr [0x5ea300] __vbaFreeObjList
005be752  mov eax, dword ptr [0x5e0614] 
005be757  add esp, 0xc 
005be75a  test eax, eax 
005be75c  jne 0x5be76f 
005be75e  push 0x5e0614 
005be763  push 0x4039a8 
005be768  call edi 
005be76a  mov eax, dword ptr [0x5e0614] 
005be76f  mov ecx, dword ptr [eax] 
005be771  push eax 
005be772  call dword ptr [ecx + 0x300] 
005be778  push eax 
005be779  lea edx, [ebp - 0x2c] 
005be77c  push edx 
005be77d  call dword ptr [0x5ea358] __vbaObjSet
005be783  lea ecx, [ebp - 0x30] 
005be786  push ecx 
005be787  mov edi, eax 
005be789  mov eax, dword ptr [edi] 
005be78b  push 1 
005be78d  push edi 
005be78e  call dword ptr [eax + 0x40] 
005be791  test eax, eax 
005be793  jge 0x5be7a0 
005be795  push 0x40 
005be797  push 0x40dadc 
005be79c  push edi 
005be79d  push eax 
005be79e  call ebx 
005be7a0  mov eax, dword ptr [ebp - 0x30] 
005be7a3  mov edx, dword ptr [eax] 
005be7a5  push -1 
005be7a7  push eax 
005be7a8  mov esi, eax 
005be7aa  call dword ptr [edx + 0x8c] 
005be7b0  test eax, eax 
005be7b2  jge 0x5be7c2 
005be7b4  push 0x8c 
005be7b9  push 0x40c980 
005be7be  push esi 
005be7bf  push eax 
005be7c0  call ebx 
005be7c2  lea eax, [ebp - 0x30] 
005be7c5  push eax 
005be7c6  lea ecx, [ebp - 0x2c] 
005be7c9  push ecx 
005be7ca  push 2 
005be7cc  call dword ptr [0x5ea300] __vbaFreeObjList
005be7d2  mov eax, dword ptr [0x5e0614] 
005be7d7  add esp, 0xc 
005be7da  test eax, eax 
005be7dc  jne 0x5be7ee 
005be7de  push 0x5e0614 
005be7e3  push 0x4039a8 
005be7e8  call dword ptr [0x5ea460] __vbaNew2
005be7ee  mov edi, dword ptr [0x5e0614] 
005be7f4  sub esp, 0x10 
005be7f7  mov ecx, 0xa 
005be7fc  mov dword ptr [ebp - 0x80], ecx 
005be7ff  mov dword ptr [ebp - 0x90], ecx 
005be805  mov ebx, esp 
005be807  mov dword ptr [ebx], ecx 
005be809  mov ecx, dword ptr [ebp - 0x8c] 
005be80f  mov dword ptr [ebx + 4], ecx 
005be812  mov eax, 0x80020004 
005be817  mov dword ptr [ebx + 8], eax 
005be81a  mov edx, eax 
005be81c  mov dword ptr [ebp - 0x88], eax 
005be822  mov eax, dword ptr [ebp - 0x84] 
005be828  mov dword ptr [ebx + 0xc], eax 
005be82b  mov eax, dword ptr [ebp - 0x80] 
005be82e  sub esp, 0x10 
005be831  mov ecx, esp 
005be833  mov dword ptr [ecx], eax 
005be835  mov eax, dword ptr [ebp - 0x7c] 
005be838  mov dword ptr [ecx + 4], eax 
005be83b  mov dword ptr [ebp - 0x78], edx 
005be83e  mov esi, dword ptr [edi] 
005be840  mov dword ptr [ecx + 8], edx 
005be843  mov edx, dword ptr [ebp - 0x74] 
005be846  push edi 
005be847  mov dword ptr [ecx + 0xc], edx 
005be84a  call dword ptr [esi + 0x2b0] 
005be850  test eax, eax 
005be852  jge 0x5be86a 
005be854  mov ebx, dword ptr [0x5ea324] 
005be85a  push 0x2b0 
005be85f  push 0x40e15c 
005be864  push edi 
005be865  push eax 
005be866  call ebx 
005be868  jmp 0x5be870 
005be86a  mov ebx, dword ptr [0x5ea324] 
005be870  push 0x5e063c 
005be875  lea eax, [ebp - 0x80] 
005be878  mov esi, 2 
005be87d  push eax 
005be87e  mov dword ptr [ebp - 0x78], esi 
005be881  mov dword ptr [ebp - 0x80], 0x8002 
005be888  call dword ptr [0x5ea3c0] __vbaVarTstEq
005be88e  test ax, ax 
005be891  je 0x5beb40 
005be897  lea edx, [ebp - 0x80] 
005be89a  mov ecx, 0x5e063c 
005be89f  mov dword ptr [ebp - 0x78], 0 
005be8a6  mov dword ptr [ebp - 0x80], esi 
005be8a9  call dword ptr [0x5ea2cc] __vbaVarMove
005be8af  mov edx, 0x40d580 
005be8b4  lea ecx, [ebp - 0x28] 
005be8b7  call dword ptr [0x5ea474] __vbaStrCopy
005be8bd  lea ecx, [ebp - 0x28] 
005be8c0  push ecx 
005be8c1  call 0x5b50f0 
005be8c6  lea ecx, [ebp - 0x28] 
005be8c9  call dword ptr [0x5ea510] __vbaFreeStr
005be8cf  mov eax, dword ptr [0x5e0614] 
005be8d4  test eax, eax 
005be8d6  jne 0x5be8ed 
005be8d8  push 0x5e0614 
005be8dd  push 0x4039a8 
005be8e2  call dword ptr [0x5ea460] __vbaNew2
005be8e8  mov eax, dword ptr [0x5e0614] 
005be8ed  mov edx, dword ptr [eax] 
005be8ef  push eax 
005be8f0  call dword ptr [edx + 0x2fc] 
005be8f6  push eax 
005be8f7  lea eax, [ebp - 0x2c] 
005be8fa  push eax 
005be8fb  call dword ptr [0x5ea358] __vbaObjSet
005be901  mov edi, eax 
005be903  mov eax, dword ptr [0x5e136c] 
005be908  test eax, eax 
005be90a  jne 0x5be91c 
005be90c  push 0x5e136c 
005be911  push 0x40c8e8 
005be916  call dword ptr [0x5ea460] __vbaNew2
005be91c  mov esi, dword ptr [0x5e136c] 
005be922  mov ecx, dword ptr [esi] 
005be924  lea edx, [ebp - 0x28] 
005be927  push edx 
005be928  push 0x70 
005be92a  push esi 
005be92b  call dword ptr [ecx + 0x30] 
005be92e  test eax, eax 
005be930  jge 0x5be93d 
005be932  push 0x30 
005be934  push 0x40c8d8 
005be939  push esi 
005be93a  push eax 
005be93b  call ebx 
005be93d  mov ecx, dword ptr [ebp - 0x28] 
005be940  mov eax, dword ptr [edi] 
005be942  push ecx 
005be943  push edi 
005be944  call dword ptr [eax + 0x54] 
005be947  test eax, eax 
005be949  jge 0x5be956 
005be94b  push 0x54 
005be94d  push 0x40dec4 
005be952  push edi 
005be953  push eax 
005be954  call ebx 
005be956  lea ecx, [ebp - 0x28] 
005be959  call dword ptr [0x5ea510] __vbaFreeStr
005be95f  lea ecx, [ebp - 0x2c] 
005be962  call dword ptr [0x5ea514] __vbaFreeObj
005be968  mov eax, dword ptr [0x5e0614] 
005be96d  test eax, eax 
005be96f  jne 0x5be981 
005be971  push 0x5e0614 
005be976  push 0x4039a8 
005be97b  call dword ptr [0x5ea460] __vbaNew2
005be981  mov esi, dword ptr [0x5e0614] 
005be987  mov edx, dword ptr [esi] 
005be989  push 0x40f0bc 
005be98e  push esi 
005be98f  call dword ptr [edx + 0x1c4] 
005be995  test eax, eax 
005be997  jge 0x5be9a7 
005be999  push 0x1c4 
005be99e  push 0x40e15c 
005be9a3  push esi 
005be9a4  push eax 
005be9a5  call ebx 
005be9a7  mov eax, dword ptr [0x5e0614] 
005be9ac  test eax, eax 
005be9ae  jne 0x5be9c5 
005be9b0  push 0x5e0614 
005be9b5  push 0x4039a8 
005be9ba  call dword ptr [0x5ea460] __vbaNew2
005be9c0  mov eax, dword ptr [0x5e0614] 
005be9c5  mov ecx, dword ptr [eax] 
005be9c7  push eax 
005be9c8  call dword ptr [ecx + 0x300] 
005be9ce  push eax 
005be9cf  lea edx, [ebp - 0x2c] 
005be9d2  push edx 
005be9d3  call dword ptr [0x5ea358] __vbaObjSet
005be9d9  lea ecx, [ebp - 0x30] 
005be9dc  push ecx 
005be9dd  mov esi, eax 
005be9df  mov eax, dword ptr [esi] 
005be9e1  push 0 
005be9e3  push esi 
005be9e4  call dword ptr [eax + 0x40] 
005be9e7  test eax, eax 
005be9e9  jge 0x5be9f6 
005be9eb  push 0x40 
005be9ed  push 0x40dadc 
005be9f2  push esi 
005be9f3  push eax 
005be9f4  call ebx 
005be9f6  mov eax, dword ptr [ebp - 0x30] 
005be9f9  mov edx, dword ptr [eax] 
005be9fb  push -1 
005be9fd  push eax 
005be9fe  mov esi, eax 
005bea00  call dword ptr [edx + 0x8c] 
005bea06  test eax, eax 
005bea08  jge 0x5bea18 
005bea0a  push 0x8c 
005bea0f  push 0x40c980 
005bea14  push esi 
005bea15  push eax 
005bea16  call ebx 
005bea18  lea eax, [ebp - 0x30] 
005bea1b  push eax 
005bea1c  lea ecx, [ebp - 0x2c] 
005bea1f  push ecx 
005bea20  push 2 
005bea22  call dword ptr [0x5ea300] __vbaFreeObjList
005bea28  mov eax, dword ptr [0x5e0614] 
005bea2d  add esp, 0xc 
005bea30  test eax, eax 
005bea32  jne 0x5bea49 
005bea34  push 0x5e0614 
005bea39  push 0x4039a8 
005bea3e  call dword ptr [0x5ea460] __vbaNew2
005bea44  mov eax, dword ptr [0x5e0614] 
005bea49  mov edx, dword ptr [eax] 
005bea4b  push eax 
005bea4c  call dword ptr [edx + 0x300] 
005bea52  push eax 
005bea53  lea eax, [ebp - 0x2c] 
005bea56  push eax 
005bea57  call dword ptr [0x5ea358] __vbaObjSet
005bea5d  lea edx, [ebp - 0x30] 
005bea60  push edx 
005bea61  mov edi, eax 
005bea63  mov ecx, dword ptr [edi] 
005bea65  push 1 
005bea67  push edi 
005bea68  call dword ptr [ecx + 0x40] 
005bea6b  test eax, eax 
005bea6d  jge 0x5bea7a 
005bea6f  push 0x40 
005bea71  push 0x40dadc 
005bea76  push edi 
005bea77  push eax 
005bea78  call ebx 
005bea7a  mov eax, dword ptr [ebp - 0x30] 
005bea7d  mov ecx, dword ptr [eax] 
005bea7f  push -1 
005bea81  push eax 
005bea82  mov esi, eax 
005bea84  call dword ptr [ecx + 0x8c] 
005bea8a  test eax, eax 
005bea8c  jge 0x5bea9c 
005bea8e  push 0x8c 
005bea93  push 0x40c980 
005bea98  push esi 
005bea99  push eax 
005bea9a  call ebx 
005bea9c  lea edx, [ebp - 0x30] 
005bea9f  push edx 
005beaa0  lea eax, [ebp - 0x2c] 
005beaa3  push eax 
005beaa4  push 2 
005beaa6  call dword ptr [0x5ea300] __vbaFreeObjList
005beaac  mov eax, dword ptr [0x5e0614] 
005beab1  add esp, 0xc 
005beab4  test eax, eax 
005beab6  jne 0x5beac8 
005beab8  push 0x5e0614 
005beabd  push 0x4039a8 
005beac2  call dword ptr [0x5ea460] __vbaNew2
005beac8  mov edi, dword ptr [0x5e0614] 
005beace  sub esp, 0x10 
005bead1  mov ecx, 0xa 
005bead6  mov dword ptr [ebp - 0x80], ecx 
005bead9  mov dword ptr [ebp - 0x90], ecx 
005beadf  mov ebx, esp 
005beae1  mov dword ptr [ebx], ecx 
005beae3  mov ecx, dword ptr [ebp - 0x8c] 
005beae9  mov dword ptr [ebx + 4], ecx 
005beaec  mov eax, 0x80020004 
005beaf1  mov dword ptr [ebx + 8], eax 
005beaf4  mov edx, eax 
005beaf6  mov dword ptr [ebp - 0x88], eax 
005beafc  mov eax, dword ptr [ebp - 0x84] 
005beb02  mov dword ptr [ebx + 0xc], eax 
005beb05  mov eax, dword ptr [ebp - 0x80] 
005beb08  sub esp, 0x10 
005beb0b  mov ecx, esp 
005beb0d  mov dword ptr [ecx], eax 
005beb0f  mov eax, dword ptr [ebp - 0x7c] 
005beb12  mov dword ptr [ecx + 4], eax 
005beb15  mov dword ptr [ebp - 0x78], edx 
005beb18  mov esi, dword ptr [edi] 
005beb1a  mov dword ptr [ecx + 8], edx 
005beb1d  mov edx, dword ptr [ebp - 0x74] 
005beb20  push edi 
005beb21  mov dword ptr [ecx + 0xc], edx 
005beb24  call dword ptr [esi + 0x2b0] 
005beb2a  test eax, eax 
005beb2c  jge 0x5beb40 
005beb2e  push 0x2b0 
005beb33  push 0x40e15c 
005beb38  push edi 
005beb39  push eax 
005beb3a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005beb40  push 0x5beb9b 
005beb45  jmp 0x5beb8e 
005beb47  test byte ptr [ebp - 4], 4 
005beb4b  je 0x5beb56 
005beb4d  lea ecx, [ebp - 0x24] 
005beb50  call dword ptr [0x5ea2d8] __vbaFreeVar
005beb56  lea ecx, [ebp - 0x28] 
005beb59  call dword ptr [0x5ea510] __vbaFreeStr
005beb5f  lea eax, [ebp - 0x30] 
005beb62  push eax 
005beb63  lea ecx, [ebp - 0x2c] 
005beb66  push ecx 
005beb67  push 2 
005beb69  call dword ptr [0x5ea300] __vbaFreeObjList
005beb6f  add esp, 0xc 
005beb72  lea edx, [ebp - 0x70] 
005beb75  push edx 
005beb76  lea eax, [ebp - 0x60] 
005beb79  push eax 
005beb7a  lea ecx, [ebp - 0x50] 
005beb7d  push ecx 
005beb7e  lea edx, [ebp - 0x40] 
005beb81  push edx 
005beb82  push 4 
005beb84  call dword ptr [0x5ea2f0] __vbaFreeVarList
005beb8a  add esp, 0x14 
005beb8d  ret  
005beb8e  lea ecx, [ebp - 0xb8] 
005beb94  jmp dword ptr [0x5ea510] __vbaFreeStr
005beb9a  ret  
005beb9b  mov eax, dword ptr [ebp + 8] 
005beb9e  mov edx, dword ptr [ebp - 0x24] 
005beba1  mov ecx, eax 
005beba3  mov dword ptr [ecx], edx 
005beba5  mov edx, dword ptr [ebp - 0x20] 
005beba8  mov dword ptr [ecx + 4], edx 
005bebab  mov edx, dword ptr [ebp - 0x1c] 
005bebae  mov dword ptr [ecx + 8], edx 
005bebb1  mov edx, dword ptr [ebp - 0x18] 
005bebb4  pop edi 
005bebb5  mov dword ptr [ecx + 0xc], edx 
005bebb8  mov ecx, dword ptr [ebp - 0x14] 
005bebbb  pop esi 
005bebbc  mov dword ptr fs:[0], ecx 
005bebc3  pop ebx 
005bebc4  mov esp, ebp 
005bebc6  pop ebp 
005bebc7  ret 8 
005bebca  nop  
005bebcb  nop  
005bebcc  nop  
005bebcd  nop  
005bebce  nop  
005bebcf  nop  
