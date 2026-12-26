005704a0  push ebp 
005704a1  mov ebp, esp 
005704a3  sub esp, 0xc 
005704a6  push 0x402376 
005704ab  mov eax, dword ptr fs:[0] 
005704b1  push eax 
005704b2  mov dword ptr fs:[0], esp 
005704b9  sub esp, 0xd0 
005704bf  push ebx 
005704c0  push esi 
005704c1  push edi 
005704c2  mov edi, dword ptr [ebp + 8] 
005704c5  mov eax, edi 
005704c7  and edi, 0xfffffffe 
005704ca  mov ecx, dword ptr [edi] 
005704cc  mov dword ptr [ebp - 0xc], esp 
005704cf  and eax, 1 
005704d2  mov dword ptr [ebp - 8], 0x401488 
005704d9  push edi 
005704da  mov dword ptr [ebp - 4], eax 
005704dd  mov dword ptr [ebp + 8], edi 
005704e0  call dword ptr [ecx + 4] 
005704e3  xor eax, eax 
005704e5  push 0x40eb84 
005704ea  lea edx, [ebp - 0x3c] 
005704ed  push edx 
005704ee  mov dword ptr [ebp - 0x24], eax 
005704f1  mov dword ptr [ebp - 0x40], eax 
005704f4  mov dword ptr [ebp - 0x44], eax 
005704f7  mov dword ptr [ebp - 0x48], eax 
005704fa  mov dword ptr [ebp - 0x4c], eax 
005704fd  mov dword ptr [ebp - 0x50], eax 
00570500  mov dword ptr [ebp - 0x54], eax 
00570503  mov dword ptr [ebp - 0x58], eax 
00570506  mov dword ptr [ebp - 0x5c], eax 
00570509  mov dword ptr [ebp - 0x60], eax 
0057050c  mov dword ptr [ebp - 0x70], eax 
0057050f  mov dword ptr [ebp - 0x80], eax 
00570512  mov dword ptr [ebp - 0x90], eax 
00570518  mov dword ptr [ebp - 0x94], eax 
0057051e  call dword ptr [0x5ea3d8] __vbaAryConstruct
00570524  mov eax, dword ptr [ebp - 0x30] 
00570527  mov esi, dword ptr [0x5ea2cc] 
0057052d  mov ebx, 2 
00570532  lea edx, [ebp - 0x90] 
00570538  lea ecx, [eax + 0x10] 
0057053b  mov dword ptr [ebp - 0x88], ebx 
00570541  mov dword ptr [ebp - 0x90], ebx 
00570547  call esi 
00570549  mov ecx, dword ptr [ebp - 0x30] 
0057054c  lea edx, [ebp - 0x90] 
00570552  add ecx, 0x20 
00570555  mov dword ptr [ebp - 0x88], 3 
0057055f  mov dword ptr [ebp - 0x90], ebx 
00570565  call esi 
00570567  mov eax, dword ptr [ebp - 0x30] 
0057056a  lea edx, [ebp - 0x90] 
00570570  lea ecx, [eax + 0x30] 
00570573  mov dword ptr [ebp - 0x88], 4 
0057057d  mov dword ptr [ebp - 0x90], ebx 
00570583  call esi 
00570585  mov ecx, dword ptr [ebp - 0x30] 
00570588  lea edx, [ebp - 0x90] 
0057058e  add ecx, 0x40 
00570591  mov dword ptr [ebp - 0x88], 5 
0057059b  mov dword ptr [ebp - 0x90], ebx 
005705a1  call esi 
005705a3  mov eax, dword ptr [ebp - 0x30] 
005705a6  lea edx, [ebp - 0x90] 
005705ac  lea ecx, [eax + 0x50] 
005705af  mov dword ptr [ebp - 0x88], 6 
005705b9  mov dword ptr [ebp - 0x90], ebx 
005705bf  call esi 
005705c1  mov ecx, dword ptr [ebp - 0x30] 
005705c4  lea edx, [ebp - 0x90] 
005705ca  add ecx, 0x60 
005705cd  mov dword ptr [ebp - 0x88], 7 
005705d7  mov dword ptr [ebp - 0x90], ebx 
005705dd  call esi 
005705df  mov eax, dword ptr [ebp - 0x30] 
005705e2  lea edx, [ebp - 0x90] 
005705e8  lea ecx, [eax + 0x70] 
005705eb  mov dword ptr [ebp - 0x88], 8 
005705f5  mov dword ptr [ebp - 0x90], ebx 
005705fb  call esi 
005705fd  mov ecx, dword ptr [ebp - 0x30] 
00570600  mov dword ptr [ebp - 0x88], 9 
0057060a  mov dword ptr [ebp - 0x90], ebx 
00570610  lea edx, [ebp - 0x90] 
00570616  add ecx, 0x80 
0057061c  call esi 
0057061e  mov eax, dword ptr [ebp - 0x30] 
00570621  lea edx, [ebp - 0x90] 
00570627  lea ecx, [eax + 0x90] 
0057062d  mov dword ptr [ebp - 0x88], 0xa 
00570637  mov dword ptr [ebp - 0x90], ebx 
0057063d  call esi 
0057063f  mov ecx, dword ptr [ebp - 0x30] 
00570642  lea edx, [ebp - 0x90] 
00570648  add ecx, 0xa0 
0057064e  mov dword ptr [ebp - 0x88], 0xb 
00570658  mov dword ptr [ebp - 0x90], ebx 
0057065e  call esi 
00570660  mov eax, dword ptr [ebp - 0x30] 
00570663  lea edx, [ebp - 0x90] 
00570669  lea ecx, [eax + 0xb0] 
0057066f  mov dword ptr [ebp - 0x88], 0xc 
00570679  mov dword ptr [ebp - 0x90], ebx 
0057067f  call esi 
00570681  mov ecx, dword ptr [ebp - 0x30] 
00570684  lea edx, [ebp - 0x90] 
0057068a  add ecx, 0xc0 
00570690  mov dword ptr [ebp - 0x88], 0xd 
0057069a  mov dword ptr [ebp - 0x90], ebx 
005706a0  call esi 
005706a2  mov eax, dword ptr [ebp - 0x30] 
005706a5  lea edx, [ebp - 0x90] 
005706ab  lea ecx, [eax + 0xd0] 
005706b1  mov dword ptr [ebp - 0x88], 0xe 
005706bb  mov dword ptr [ebp - 0x90], ebx 
005706c1  call esi 
005706c3  mov ecx, dword ptr [ebp - 0x30] 
005706c6  lea edx, [ebp - 0x90] 
005706cc  add ecx, 0xe0 
005706d2  mov dword ptr [ebp - 0x88], 0xf 
005706dc  mov dword ptr [ebp - 0x90], ebx 
005706e2  call esi 
005706e4  mov eax, dword ptr [ebp - 0x30] 
005706e7  lea edx, [ebp - 0x90] 
005706ed  lea ecx, [eax + 0xf0] 
005706f3  mov dword ptr [ebp - 0x88], 0x10 
005706fd  mov dword ptr [ebp - 0x90], ebx 
00570703  call esi 
00570705  mov ecx, dword ptr [ebp - 0x30] 
00570708  lea edx, [ebp - 0x90] 
0057070e  add ecx, 0x100 
00570714  mov dword ptr [ebp - 0x88], 0x11 
0057071e  mov dword ptr [ebp - 0x90], ebx 
00570724  call esi 
00570726  mov edx, dword ptr [edi] 
00570728  push edi 
00570729  call dword ptr [edx + 0x2fc] 
0057072f  push eax 
00570730  lea eax, [ebp - 0x48] 
00570733  push eax 
00570734  call dword ptr [0x5ea358] __vbaObjSet
0057073a  lea edx, [ebp - 0x40] 
0057073d  mov esi, eax 
0057073f  mov ecx, dword ptr [esi] 
00570741  push edx 
00570742  push esi 
00570743  call dword ptr [ecx + 0x70] 
00570746  test eax, eax 
00570748  jge 0x570759 
0057074a  push 0x70 
0057074c  push 0x40e0fc 
00570751  push esi 
00570752  push eax 
00570753  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570759  mov eax, dword ptr [ebp - 0x40] 
0057075c  push eax 
0057075d  call dword ptr [0x5ea518] rtcR8ValFromBstr
00570763  call dword ptr [0x5ea384] __vbaFpR8
00570769  fcomp qword ptr [0x401248] 
0057076f  fnstsw ax 
00570771  test ah, 0x40 
00570774  je 0x57077d 
00570776  mov esi, 1 
0057077b  jmp 0x57077f 
0057077d  xor esi, esi 
0057077f  lea ecx, [ebp - 0x40] 
00570782  call dword ptr [0x5ea510] __vbaFreeStr
00570788  lea ecx, [ebp - 0x48] 
0057078b  call dword ptr [0x5ea514] __vbaFreeObj
00570791  neg esi 
00570793  test si, si 
00570796  je 0x57084a 
0057079c  mov ecx, dword ptr [edi] 
0057079e  push edi 
0057079f  call dword ptr [ecx + 0x2fc] 
005707a5  push eax 
005707a6  lea edx, [ebp - 0x48] 
005707a9  push edx 
005707aa  call dword ptr [0x5ea358] __vbaObjSet
005707b0  mov esi, dword ptr [eax] 
005707b2  push 1 
005707b4  mov dword ptr [ebp - 0xa0], eax 
005707ba  call dword ptr [0x5ea2b8] __vbaStrI2
005707c0  mov edx, eax 
005707c2  lea ecx, [ebp - 0x40] 
005707c5  call dword ptr [0x5ea4e8] __vbaStrMove
005707cb  push eax 
005707cc  mov dword ptr [ebp - 0xd4], esi 
005707d2  mov esi, dword ptr [ebp - 0xa0] 
005707d8  mov eax, dword ptr [ebp - 0xd4] 
005707de  push esi 
005707df  call dword ptr [eax + 0x74] 
005707e2  test eax, eax 
005707e4  jge 0x5707f5 
005707e6  push 0x74 
005707e8  push 0x40e0fc 
005707ed  push esi 
005707ee  push eax 
005707ef  call dword ptr [0x5ea324] __vbaHresultCheckObj
005707f5  lea ecx, [ebp - 0x40] 
005707f8  call dword ptr [0x5ea510] __vbaFreeStr
005707fe  lea ecx, [ebp - 0x48] 
00570801  call dword ptr [0x5ea514] __vbaFreeObj
00570807  mov eax, dword ptr [0x5e0600] 
0057080c  test eax, eax 
0057080e  jne 0x570820 
00570810  push 0x5e0600 
00570815  push 0x40a204 
0057081a  call dword ptr [0x5ea460] __vbaNew2
00570820  mov esi, dword ptr [0x5e0600] 
00570826  mov ecx, dword ptr [esi] 
00570828  push 0x40e150 
0057082d  push esi 
0057082e  call dword ptr [ecx + 0x1c4] 
00570834  test eax, eax 
00570836  jge 0x57084a 
00570838  push 0x1c4 
0057083d  push 0x40dafc 
00570842  push esi 
00570843  push eax 
00570844  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057084a  mov edx, dword ptr [edi] 
0057084c  push edi 
0057084d  call dword ptr [edx + 0x2fc] 
00570853  push eax 
00570854  lea eax, [ebp - 0x48] 
00570857  push eax 
00570858  call dword ptr [0x5ea358] __vbaObjSet
0057085e  lea edx, [ebp - 0x40] 
00570861  mov esi, eax 
00570863  mov ecx, dword ptr [esi] 
00570865  push edx 
00570866  push esi 
00570867  call dword ptr [ecx + 0x70] 
0057086a  test eax, eax 
0057086c  jge 0x57087d 
0057086e  push 0x70 
00570870  push 0x40e0fc 
00570875  push esi 
00570876  push eax 
00570877  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057087d  mov eax, dword ptr [ebp - 0x40] 
00570880  push eax 
00570881  call dword ptr [0x5ea518] rtcR8ValFromBstr
00570887  call dword ptr [0x5ea384] __vbaFpR8
0057088d  fcomp qword ptr [0x401260] 
00570893  fnstsw ax 
00570895  test ah, 0x40 
00570898  je 0x5708a1 
0057089a  mov esi, 1 
0057089f  jmp 0x5708a3 
005708a1  xor esi, esi 
005708a3  lea ecx, [ebp - 0x40] 
005708a6  call dword ptr [0x5ea510] __vbaFreeStr
005708ac  lea ecx, [ebp - 0x48] 
005708af  call dword ptr [0x5ea514] __vbaFreeObj
005708b5  neg esi 
005708b7  test si, si 
005708ba  je 0x570d47 
005708c0  mov ecx, dword ptr [edi] 
005708c2  push edi 
005708c3  call dword ptr [ecx + 0x2fc] 
005708c9  push eax 
005708ca  lea edx, [ebp - 0x48] 
005708cd  push edx 
005708ce  call dword ptr [0x5ea358] __vbaObjSet
005708d4  mov esi, dword ptr [eax] 
005708d6  push 0 
005708d8  mov dword ptr [ebp - 0xa0], eax 
005708de  call dword ptr [0x5ea2b8] __vbaStrI2
005708e4  mov edx, eax 
005708e6  lea ecx, [ebp - 0x40] 
005708e9  call dword ptr [0x5ea4e8] __vbaStrMove
005708ef  push eax 
005708f0  mov dword ptr [ebp - 0xd8], esi 
005708f6  mov esi, dword ptr [ebp - 0xa0] 
005708fc  mov eax, dword ptr [ebp - 0xd8] 
00570902  push esi 
00570903  call dword ptr [eax + 0x74] 
00570906  test eax, eax 
00570908  jge 0x570919 
0057090a  push 0x74 
0057090c  push 0x40e0fc 
00570911  push esi 
00570912  push eax 
00570913  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570919  lea ecx, [ebp - 0x40] 
0057091c  call dword ptr [0x5ea510] __vbaFreeStr
00570922  lea ecx, [ebp - 0x48] 
00570925  call dword ptr [0x5ea514] __vbaFreeObj
0057092b  mov eax, dword ptr [0x5e0600] 
00570930  test eax, eax 
00570932  jne 0x570944 
00570934  push 0x5e0600 
00570939  push 0x40a204 
0057093e  call dword ptr [0x5ea460] __vbaNew2
00570944  mov esi, dword ptr [0x5e0600] 
0057094a  mov ecx, dword ptr [esi] 
0057094c  lea edx, [ebp - 0x40] 
0057094f  push edx 
00570950  push esi 
00570951  call dword ptr [ecx + 0x1c0] 
00570957  test eax, eax 
00570959  jge 0x57096d 
0057095b  push 0x1c0 
00570960  push 0x40dafc 
00570965  push esi 
00570966  push eax 
00570967  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057096d  mov eax, dword ptr [ebp - 0x40] 
00570970  push eax 
00570971  push 0x40e150 
00570976  call dword ptr [0x5ea3bc] __vbaStrCmp
0057097c  mov esi, eax 
0057097e  neg esi 
00570980  sbb esi, esi 
00570982  inc esi 
00570983  lea ecx, [ebp - 0x40] 
00570986  neg esi 
00570988  call dword ptr [0x5ea510] __vbaFreeStr
0057098e  test si, si 
00570991  je 0x570bf0 
00570997  mov eax, dword ptr [0x5e0600] 
0057099c  test eax, eax 
0057099e  jne 0x5709b4 
005709a0  mov ebx, dword ptr [0x5ea460] 
005709a6  push 0x5e0600 
005709ab  push 0x40a204 
005709b0  call ebx 
005709b2  jmp 0x5709ba 
005709b4  mov ebx, dword ptr [0x5ea460] 
005709ba  mov esi, dword ptr [0x5e0600] 
005709c0  mov ecx, dword ptr [esi] 
005709c2  push esi 
005709c3  call dword ptr [ecx + 0x2b4] 
005709c9  test eax, eax 
005709cb  jge 0x5709e3 
005709cd  mov edi, dword ptr [0x5ea324] 
005709d3  push 0x2b4 
005709d8  push 0x40dafc 
005709dd  push esi 
005709de  push eax 
005709df  call edi 
005709e1  jmp 0x5709e9 
005709e3  mov edi, dword ptr [0x5ea324] 
005709e9  mov eax, dword ptr [0x5e0588] 
005709ee  test eax, eax 
005709f0  jne 0x5709fe 
005709f2  push 0x5e0588 
005709f7  push 0x4090f8 
005709fc  call ebx 
005709fe  mov esi, dword ptr [0x5e0588] 
00570a04  mov edx, dword ptr [esi] 
00570a06  push esi 
00570a07  call dword ptr [edx + 0x2b4] 
00570a0d  test eax, eax 
00570a0f  jge 0x570a1f 
00570a11  push 0x2b4 
00570a16  push 0x40cc6c 
00570a1b  push esi 
00570a1c  push eax 
00570a1d  call edi 
00570a1f  mov eax, dword ptr [0x5e05b0] 
00570a24  test eax, eax 
00570a26  jne 0x570a34 
00570a28  push 0x5e05b0 
00570a2d  push 0x40802c 
00570a32  call ebx 
00570a34  mov esi, dword ptr [0x5e05b0] 
00570a3a  mov eax, dword ptr [esi] 
00570a3c  push esi 
00570a3d  call dword ptr [eax + 0x2b4] 
00570a43  test eax, eax 
00570a45  jge 0x570a55 
00570a47  push 0x2b4 
00570a4c  push 0x40d1d0 
00570a51  push esi 
00570a52  push eax 
00570a53  call edi 
00570a55  push 0 
00570a57  push 0x40eb74 
00570a5c  lea ecx, [ebp - 0x24] 
00570a5f  push ecx 
00570a60  call dword ptr [0x5ea3c4] __vbaObjVar
00570a66  push eax 
00570a67  call dword ptr [0x5ea4ac] __vbaLateMemCall
00570a6d  mov eax, dword ptr [0x5e05d8] 
00570a72  add esp, 0xc 
00570a75  test eax, eax 
00570a77  jne 0x570a85 
00570a79  push 0x5e05d8 
00570a7e  push 0x403f60 
00570a83  call ebx 
00570a85  mov esi, dword ptr [0x5e05d8] 
00570a8b  mov edx, dword ptr [esi] 
00570a8d  push esi 
00570a8e  call dword ptr [edx + 0x2b4] 
00570a94  test eax, eax 
00570a96  jge 0x570aa6 
00570a98  push 0x2b4 
00570a9d  push 0x40d840 
00570aa2  push esi 
00570aa3  push eax 
00570aa4  call edi 
00570aa6  mov eax, dword ptr [0x5e136c] 
00570aab  test eax, eax 
00570aad  jne 0x570abb 
00570aaf  push 0x5e136c 
00570ab4  push 0x40c8e8 
00570ab9  call ebx 
00570abb  mov eax, dword ptr [0x5e0588] 
00570ac0  test eax, eax 
00570ac2  mov esi, dword ptr [0x5e136c] 
00570ac8  jne 0x570ad6 
00570aca  push 0x5e0588 
00570acf  push 0x4090f8 
00570ad4  call ebx 
00570ad6  mov eax, dword ptr [0x5e0588] 
00570adb  mov edi, dword ptr [0x5ea364] 
00570ae1  mov ebx, dword ptr [esi] 
00570ae3  push eax 
00570ae4  lea ecx, [ebp - 0x48] 
00570ae7  push ecx 
00570ae8  call edi 
00570aea  push eax 
00570aeb  push esi 
00570aec  call dword ptr [ebx + 0x10] 
00570aef  test eax, eax 
00570af1  jge 0x570b02 
00570af3  push 0x10 
00570af5  push 0x40c8d8 
00570afa  push esi 
00570afb  push eax 
00570afc  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570b02  lea ecx, [ebp - 0x48] 
00570b05  call dword ptr [0x5ea514] __vbaFreeObj
00570b0b  mov eax, dword ptr [0x5e136c] 
00570b10  test eax, eax 
00570b12  jne 0x570b24 
00570b14  push 0x5e136c 
00570b19  push 0x40c8e8 
00570b1e  call dword ptr [0x5ea460] __vbaNew2
00570b24  mov eax, dword ptr [0x5e05b0] 
00570b29  test eax, eax 
00570b2b  mov esi, dword ptr [0x5e136c] 
00570b31  jne 0x570b43 
00570b33  push 0x5e05b0 
00570b38  push 0x40802c 
00570b3d  call dword ptr [0x5ea460] __vbaNew2
00570b43  mov edx, dword ptr [0x5e05b0] 
00570b49  mov ebx, dword ptr [esi] 
00570b4b  push edx 
00570b4c  lea eax, [ebp - 0x48] 
00570b4f  push eax 
00570b50  call edi 
00570b52  push eax 
00570b53  push esi 
00570b54  call dword ptr [ebx + 0x10] 
00570b57  test eax, eax 
00570b59  jge 0x570b6a 
00570b5b  push 0x10 
00570b5d  push 0x40c8d8 
00570b62  push esi 
00570b63  push eax 
00570b64  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570b6a  mov ebx, dword ptr [0x5ea514] 
00570b70  lea ecx, [ebp - 0x48] 
00570b73  call ebx 
00570b75  mov eax, dword ptr [0x5e136c] 
00570b7a  test eax, eax 
00570b7c  jne 0x570b8e 
00570b7e  push 0x5e136c 
00570b83  push 0x40c8e8 
00570b88  call dword ptr [0x5ea460] __vbaNew2
00570b8e  mov eax, dword ptr [0x5e05d8] 
00570b93  test eax, eax 
00570b95  mov esi, dword ptr [0x5e136c] 
00570b9b  jne 0x570bad 
00570b9d  push 0x5e05d8 
00570ba2  push 0x403f60 
00570ba7  call dword ptr [0x5ea460] __vbaNew2
00570bad  mov ecx, dword ptr [0x5e05d8] 
00570bb3  mov edx, dword ptr [esi] 
00570bb5  push ecx 
00570bb6  lea eax, [ebp - 0x48] 
00570bb9  push eax 
00570bba  mov dword ptr [ebp - 0xdc], edx 
00570bc0  call edi 
00570bc2  mov ecx, dword ptr [ebp - 0xdc] 
00570bc8  push eax 
00570bc9  push esi 
00570bca  call dword ptr [ecx + 0x10] 
00570bcd  test eax, eax 
00570bcf  jge 0x570be0 
00570bd1  push 0x10 
00570bd3  push 0x40c8d8 
00570bd8  push esi 
00570bd9  push eax 
00570bda  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570be0  lea ecx, [ebp - 0x48] 
00570be3  call ebx 
00570be5  call dword ptr [0x5ea2ec] __vbaEnd
00570beb  jmp 0x570f82 
00570bf0  mov edx, dword ptr [edi] 
00570bf2  push edi 
00570bf3  call dword ptr [edx + 0x300] 
00570bf9  mov esi, dword ptr [0x5ea358] 
00570bff  push eax 
00570c00  lea eax, [ebp - 0x5c] 
00570c03  push eax 
00570c04  call esi 
00570c06  mov ecx, dword ptr [edi] 
00570c08  push 0x40c928 
00570c0d  push 0 
00570c0f  push 4 
00570c11  push edi 
00570c12  mov dword ptr [ebp - 0xb0], eax 
00570c18  call dword ptr [ecx + 0x3d8] 
00570c1e  push eax 
00570c1f  lea edx, [ebp - 0x48] 
00570c22  push edx 
00570c23  call esi 
00570c25  push eax 
00570c26  lea eax, [ebp - 0x70] 
00570c29  push eax 
00570c2a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00570c30  add esp, 0x10 
00570c33  push eax 
00570c34  call dword ptr [0x5ea3d4] __vbaCastObjVar
00570c3a  push eax 
00570c3b  lea ecx, [ebp - 0x4c] 
00570c3e  push ecx 
00570c3f  call esi 
00570c41  mov esi, eax 
00570c43  lea eax, [ebp - 0x50] 
00570c46  push eax 
00570c47  lea ecx, [ebp - 0x80] 
00570c4a  push ecx 
00570c4b  mov dword ptr [ebp - 0x78], 1 
00570c52  mov dword ptr [ebp - 0x80], ebx 
00570c55  mov edx, dword ptr [esi] 
00570c57  push esi 
00570c58  call dword ptr [edx + 0x24] 
00570c5b  test eax, eax 
00570c5d  jge 0x570c6e 
00570c5f  push 0x24 
00570c61  push 0x40c928 
00570c66  push esi 
00570c67  push eax 
00570c68  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570c6e  mov eax, dword ptr [ebp - 0x50] 
00570c71  mov edx, dword ptr [eax] 
00570c73  lea ecx, [ebp - 0x54] 
00570c76  push ecx 
00570c77  push eax 
00570c78  mov esi, eax 
00570c7a  call dword ptr [edx + 0x34] 
00570c7d  test eax, eax 
00570c7f  jge 0x570c90 
00570c81  push 0x34 
00570c83  push 0x40c970 
00570c88  push esi 
00570c89  push eax 
00570c8a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570c90  mov eax, dword ptr [ebp - 0x54] 
00570c93  mov edx, dword ptr [ebp - 0xb0] 
00570c99  push eax 
00570c9a  lea eax, [ebp - 0x58] 
00570c9d  mov dword ptr [ebp - 0x54], 0 
00570ca4  mov esi, dword ptr [edx] 
00570ca6  push eax 
00570ca7  call dword ptr [0x5ea358] __vbaObjSet
00570cad  mov dword ptr [ebp - 0xe0], esi 
00570cb3  mov esi, dword ptr [ebp - 0xb0] 
00570cb9  mov ecx, dword ptr [ebp - 0xe0] 
00570cbf  push eax 
00570cc0  push esi 
00570cc1  call dword ptr [ecx + 0x64] 
00570cc4  test eax, eax 
00570cc6  jge 0x570cd7 
00570cc8  push 0x64 
00570cca  push 0x40d8e0 
00570ccf  push esi 
00570cd0  push eax 
00570cd1  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570cd7  lea edx, [ebp - 0x5c] 
00570cda  push edx 
00570cdb  lea eax, [ebp - 0x58] 
00570cde  push eax 
00570cdf  lea ecx, [ebp - 0x50] 
00570ce2  push ecx 
00570ce3  lea edx, [ebp - 0x4c] 
00570ce6  push edx 
00570ce7  lea eax, [ebp - 0x48] 
00570cea  push eax 
00570ceb  push 5 
00570ced  call dword ptr [0x5ea300] __vbaFreeObjList
00570cf3  add esp, 0x18 
00570cf6  lea ecx, [ebp - 0x80] 
00570cf9  push ecx 
00570cfa  lea edx, [ebp - 0x70] 
00570cfd  push edx 
00570cfe  push ebx 
00570cff  call dword ptr [0x5ea2f0] __vbaFreeVarList
00570d05  mov eax, dword ptr [edi] 
00570d07  add esp, 0xc 
00570d0a  push edi 
00570d0b  call dword ptr [eax + 0x2fc] 
00570d11  push eax 
00570d12  lea ecx, [ebp - 0x48] 
00570d15  push ecx 
00570d16  call dword ptr [0x5ea358] __vbaObjSet
00570d1c  mov esi, eax 
00570d1e  mov edx, dword ptr [esi] 
00570d20  push 0 
00570d22  push esi 
00570d23  call dword ptr [edx + 0x5c] 
00570d26  test eax, eax 
00570d28  jge 0x570d39 
00570d2a  push 0x5c 
00570d2c  push 0x40e0fc 
00570d31  push esi 
00570d32  push eax 
00570d33  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570d39  lea ecx, [ebp - 0x48] 
00570d3c  call dword ptr [0x5ea514] __vbaFreeObj
00570d42  jmp 0x570f82 
00570d47  mov eax, dword ptr [edi] 
00570d49  push edi 
00570d4a  call dword ptr [eax + 0x2fc] 
00570d50  push eax 
00570d51  lea ecx, [ebp - 0x48] 
00570d54  push ecx 
00570d55  call dword ptr [0x5ea358] __vbaObjSet
00570d5b  mov esi, eax 
00570d5d  mov edx, dword ptr [esi] 
00570d5f  lea eax, [ebp - 0x40] 
00570d62  push eax 
00570d63  push esi 
00570d64  call dword ptr [edx + 0x70] 
00570d67  test eax, eax 
00570d69  jge 0x570d7a 
00570d6b  push 0x70 
00570d6d  push 0x40e0fc 
00570d72  push esi 
00570d73  push eax 
00570d74  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570d7a  mov ecx, dword ptr [ebp - 0x40] 
00570d7d  push ecx 
00570d7e  call dword ptr [0x5ea518] rtcR8ValFromBstr
00570d84  fstp qword ptr [ebp - 0x9c] 
00570d8a  mov edx, dword ptr [edi] 
00570d8c  push edi 
00570d8d  call dword ptr [edx + 0x300] 
00570d93  mov esi, dword ptr [0x5ea358] 
00570d99  push eax 
00570d9a  lea eax, [ebp - 0x60] 
00570d9d  push eax 
00570d9e  call esi 
00570da0  mov ecx, dword ptr [edi] 
00570da2  push 0x40c928 
00570da7  push 0 
00570da9  push 4 
00570dab  push edi 
00570dac  mov dword ptr [ebp - 0xbc], eax 
00570db2  call dword ptr [ecx + 0x3d8] 
00570db8  push eax 
00570db9  lea edx, [ebp - 0x4c] 
00570dbc  push edx 
00570dbd  call esi 
00570dbf  push eax 
00570dc0  lea eax, [ebp - 0x70] 
00570dc3  push eax 
00570dc4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00570dca  add esp, 0x10 
00570dcd  push eax 
00570dce  call dword ptr [0x5ea3d4] __vbaCastObjVar
00570dd4  push eax 
00570dd5  lea ecx, [ebp - 0x50] 
00570dd8  push ecx 
00570dd9  call esi 
00570ddb  fld qword ptr [ebp - 0x9c] 
00570de1  mov dword ptr [ebp - 0xac], eax 
00570de7  call dword ptr [0x5ea4cc] __vbaFpI4
00570ded  mov esi, eax 
00570def  cmp esi, 0x12 
00570df2  jb 0x570dfa 
00570df4  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
00570dfa  mov eax, dword ptr [ebp - 0xac] 
00570e00  mov edx, dword ptr [eax] 
00570e02  lea ecx, [ebp - 0x54] 
00570e05  push ecx 
00570e06  mov ecx, dword ptr [ebp - 0x30] 
00570e09  shl esi, 4 
00570e0c  add esi, ecx 
00570e0e  push esi 
00570e0f  push eax 
00570e10  call dword ptr [edx + 0x24] 
00570e13  test eax, eax 
00570e15  jge 0x570e2c 
00570e17  mov edx, dword ptr [ebp - 0xac] 
00570e1d  push 0x24 
00570e1f  push 0x40c928 
00570e24  push edx 
00570e25  push eax 
00570e26  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570e2c  mov eax, dword ptr [ebp - 0x54] 
00570e2f  mov ecx, dword ptr [eax] 
00570e31  lea edx, [ebp - 0x58] 
00570e34  push edx 
00570e35  push eax 
00570e36  mov esi, eax 
00570e38  call dword ptr [ecx + 0x34] 
00570e3b  test eax, eax 
00570e3d  jge 0x570e4e 
00570e3f  push 0x34 
00570e41  push 0x40c970 
00570e46  push esi 
00570e47  push eax 
00570e48  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570e4e  mov eax, dword ptr [ebp - 0x58] 
00570e51  mov ecx, dword ptr [ebp - 0xbc] 
00570e57  push eax 
00570e58  lea edx, [ebp - 0x5c] 
00570e5b  mov dword ptr [ebp - 0x58], 0 
00570e62  mov esi, dword ptr [ecx] 
00570e64  push edx 
00570e65  call dword ptr [0x5ea358] __vbaObjSet
00570e6b  push eax 
00570e6c  mov dword ptr [ebp - 0xe4], esi 
00570e72  mov esi, dword ptr [ebp - 0xbc] 
00570e78  mov eax, dword ptr [ebp - 0xe4] 
00570e7e  push esi 
00570e7f  call dword ptr [eax + 0x64] 
00570e82  test eax, eax 
00570e84  jge 0x570e95 
00570e86  push 0x64 
00570e88  push 0x40d8e0 
00570e8d  push esi 
00570e8e  push eax 
00570e8f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570e95  lea ecx, [ebp - 0x40] 
00570e98  call dword ptr [0x5ea510] __vbaFreeStr
00570e9e  lea ecx, [ebp - 0x60] 
00570ea1  push ecx 
00570ea2  lea edx, [ebp - 0x5c] 
00570ea5  push edx 
00570ea6  lea eax, [ebp - 0x54] 
00570ea9  push eax 
00570eaa  lea ecx, [ebp - 0x50] 
00570ead  push ecx 
00570eae  lea edx, [ebp - 0x4c] 
00570eb1  push edx 
00570eb2  lea eax, [ebp - 0x48] 
00570eb5  push eax 
00570eb6  push 6 
00570eb8  call dword ptr [0x5ea300] __vbaFreeObjList
00570ebe  add esp, 0x1c 
00570ec1  lea ecx, [ebp - 0x70] 
00570ec4  call dword ptr [0x5ea2d8] __vbaFreeVar
00570eca  mov ecx, dword ptr [edi] 
00570ecc  push edi 
00570ecd  call dword ptr [ecx + 0x2fc] 
00570ed3  push eax 
00570ed4  lea edx, [ebp - 0x4c] 
00570ed7  push edx 
00570ed8  call dword ptr [0x5ea358] __vbaObjSet
00570ede  mov esi, eax 
00570ee0  mov eax, dword ptr [edi] 
00570ee2  push edi 
00570ee3  call dword ptr [eax + 0x2fc] 
00570ee9  push eax 
00570eea  lea ecx, [ebp - 0x48] 
00570eed  push ecx 
00570eee  call dword ptr [0x5ea358] __vbaObjSet
00570ef4  mov edi, eax 
00570ef6  mov edx, dword ptr [edi] 
00570ef8  lea eax, [ebp - 0x40] 
00570efb  push eax 
00570efc  push edi 
00570efd  call dword ptr [edx + 0x70] 
00570f00  test eax, eax 
00570f02  jge 0x570f13 
00570f04  push 0x70 
00570f06  push 0x40e0fc 
00570f0b  push edi 
00570f0c  push eax 
00570f0d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570f13  mov ecx, dword ptr [ebp - 0x40] 
00570f16  mov edi, dword ptr [esi] 
00570f18  push ecx 
00570f19  call dword ptr [0x5ea518] rtcR8ValFromBstr
00570f1f  fsub qword ptr [0x401258] 
00570f25  sub esp, 8 
00570f28  fnstsw ax 
00570f2a  test al, 0xd 
00570f2c  jne 0x571023 
00570f32  fstp qword ptr [esp] 
00570f35  call dword ptr [0x5ea3ec] __vbaStrR8
00570f3b  mov edx, eax 
00570f3d  lea ecx, [ebp - 0x44] 
00570f40  call dword ptr [0x5ea4e8] __vbaStrMove
00570f46  push eax 
00570f47  push esi 
00570f48  call dword ptr [edi + 0x74] 
00570f4b  test eax, eax 
00570f4d  jge 0x570f5e 
00570f4f  push 0x74 
00570f51  push 0x40e0fc 
00570f56  push esi 
00570f57  push eax 
00570f58  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570f5e  lea edx, [ebp - 0x44] 
00570f61  push edx 
00570f62  lea eax, [ebp - 0x40] 
00570f65  push eax 
00570f66  push ebx 
00570f67  call dword ptr [0x5ea484] __vbaFreeStrList
00570f6d  add esp, 0xc 
00570f70  lea ecx, [ebp - 0x4c] 
00570f73  push ecx 
00570f74  lea edx, [ebp - 0x48] 
00570f77  push edx 
00570f78  push ebx 
00570f79  call dword ptr [0x5ea300] __vbaFreeObjList
00570f7f  add esp, 0xc 
00570f82  mov dword ptr [ebp - 4], 0 
00570f89  wait  
00570f8a  push 0x571004 
00570f8f  jmp 0x570fe2 
00570f91  lea eax, [ebp - 0x44] 
00570f94  push eax 
00570f95  lea ecx, [ebp - 0x40] 
00570f98  push ecx 
00570f99  mov ebx, 2 
00570f9e  push ebx 
00570f9f  call dword ptr [0x5ea484] __vbaFreeStrList
00570fa5  add esp, 0xc 
00570fa8  lea edx, [ebp - 0x60] 
00570fab  push edx 
00570fac  lea eax, [ebp - 0x5c] 
00570faf  push eax 
00570fb0  lea ecx, [ebp - 0x58] 
00570fb3  push ecx 
00570fb4  lea edx, [ebp - 0x54] 
00570fb7  push edx 
00570fb8  lea eax, [ebp - 0x50] 
00570fbb  push eax 
00570fbc  lea ecx, [ebp - 0x4c] 
00570fbf  push ecx 
00570fc0  lea edx, [ebp - 0x48] 
00570fc3  push edx 
00570fc4  push 7 
00570fc6  call dword ptr [0x5ea300] __vbaFreeObjList
00570fcc  add esp, 0x20 
00570fcf  lea eax, [ebp - 0x80] 
00570fd2  push eax 
00570fd3  lea ecx, [ebp - 0x70] 
00570fd6  push ecx 
00570fd7  push ebx 
00570fd8  call dword ptr [0x5ea2f0] __vbaFreeVarList
00570fde  add esp, 0xc 
00570fe1  ret  
00570fe2  lea ecx, [ebp - 0x24] 
00570fe5  call dword ptr [0x5ea2d8] __vbaFreeVar
00570feb  lea eax, [ebp - 0x94] 
00570ff1  push eax 
00570ff2  lea edx, [ebp - 0x3c] 
00570ff5  push 0 
00570ff7  mov dword ptr [ebp - 0x94], edx 
00570ffd  call dword ptr [0x5ea330] __vbaAryDestruct
00571003  ret  
00571004  mov eax, dword ptr [ebp + 8] 
00571007  mov ecx, dword ptr [eax] 
00571009  push eax 
0057100a  call dword ptr [ecx + 8] 
0057100d  mov ecx, dword ptr [ebp - 0x14] 
00571010  mov eax, dword ptr [ebp - 4] 
00571013  pop edi 
00571014  pop esi 
00571015  mov dword ptr fs:[0], ecx 
0057101c  pop ebx 
0057101d  mov esp, ebp 
0057101f  pop ebp 
00571020  ret 4 
00571023  jmp 0x40237c 
00571028  nop  
00571029  nop  
0057102a  nop  
0057102b  nop  
0057102c  nop  
0057102d  nop  
0057102e  nop  
0057102f  nop  
