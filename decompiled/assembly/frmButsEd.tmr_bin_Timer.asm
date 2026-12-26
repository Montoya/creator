00567410  push ebp 
00567411  mov ebp, esp 
00567413  sub esp, 0xc 
00567416  push 0x402376 
0056741b  mov eax, dword ptr fs:[0] 
00567421  push eax 
00567422  mov dword ptr fs:[0], esp 
00567429  sub esp, 0xfc 
0056742f  push ebx 
00567430  push esi 
00567431  mov esi, dword ptr [ebp + 8] 
00567434  push edi 
00567435  mov eax, esi 
00567437  and esi, 0xfffffffe 
0056743a  mov ecx, dword ptr [esi] 
0056743c  mov dword ptr [ebp - 0xc], esp 
0056743f  and eax, 1 
00567442  mov dword ptr [ebp - 8], 0x401358 
00567449  push esi 
0056744a  mov dword ptr [ebp - 4], eax 
0056744d  mov dword ptr [ebp + 8], esi 
00567450  call dword ptr [ecx + 4] 
00567453  xor eax, eax 
00567455  push 0x40eb5c 
0056745a  lea edx, [ebp - 0x3c] 
0056745d  push edx 
0056745e  mov dword ptr [ebp - 0x24], eax 
00567461  mov dword ptr [ebp - 0x40], eax 
00567464  mov dword ptr [ebp - 0x44], eax 
00567467  mov dword ptr [ebp - 0x48], eax 
0056746a  mov dword ptr [ebp - 0x4c], eax 
0056746d  mov dword ptr [ebp - 0x50], eax 
00567470  mov dword ptr [ebp - 0x54], eax 
00567473  mov dword ptr [ebp - 0x58], eax 
00567476  mov dword ptr [ebp - 0x5c], eax 
00567479  mov dword ptr [ebp - 0x60], eax 
0056747c  mov dword ptr [ebp - 0x70], eax 
0056747f  mov dword ptr [ebp - 0x80], eax 
00567482  mov dword ptr [ebp - 0x90], eax 
00567488  mov dword ptr [ebp - 0xa0], eax 
0056748e  mov dword ptr [ebp - 0xa4], eax 
00567494  mov dword ptr [ebp - 0xa8], eax 
0056749a  call dword ptr [0x5ea3d8] __vbaAryConstruct
005674a0  mov eax, dword ptr [ebp - 0x30] 
005674a3  mov ebx, dword ptr [0x5ea2cc] 
005674a9  mov edi, 2 
005674ae  lea edx, [ebp - 0x90] 
005674b4  lea ecx, [eax + 0x10] 
005674b7  mov dword ptr [ebp - 0x88], 4 
005674c1  mov dword ptr [ebp - 0x90], edi 
005674c7  call ebx 
005674c9  mov ecx, dword ptr [ebp - 0x30] 
005674cc  lea edx, [ebp - 0x90] 
005674d2  add ecx, 0x20 
005674d5  mov dword ptr [ebp - 0x88], 3 
005674df  mov dword ptr [ebp - 0x90], edi 
005674e5  call ebx 
005674e7  mov eax, dword ptr [ebp - 0x30] 
005674ea  lea edx, [ebp - 0x90] 
005674f0  lea ecx, [eax + 0x30] 
005674f3  mov dword ptr [ebp - 0x88], edi 
005674f9  mov dword ptr [ebp - 0x90], edi 
005674ff  call ebx 
00567501  mov ecx, dword ptr [ebp - 0x30] 
00567504  lea edx, [ebp - 0x90] 
0056750a  add ecx, 0x40 
0056750d  mov dword ptr [ebp - 0x88], 1 
00567517  mov dword ptr [ebp - 0x90], edi 
0056751d  call ebx 
0056751f  mov eax, dword ptr [ebp - 0x30] 
00567522  lea edx, [ebp - 0x90] 
00567528  lea ecx, [eax + 0x50] 
0056752b  mov dword ptr [ebp - 0x88], 1 
00567535  mov dword ptr [ebp - 0x90], edi 
0056753b  call ebx 
0056753d  mov ecx, dword ptr [ebp - 0x30] 
00567540  lea edx, [ebp - 0x90] 
00567546  add ecx, 0x60 
00567549  mov dword ptr [ebp - 0x88], 1 
00567553  mov dword ptr [ebp - 0x90], edi 
00567559  call ebx 
0056755b  mov eax, dword ptr [ebp - 0x30] 
0056755e  lea edx, [ebp - 0x90] 
00567564  lea ecx, [eax + 0x70] 
00567567  mov dword ptr [ebp - 0x88], edi 
0056756d  mov dword ptr [ebp - 0x90], edi 
00567573  call ebx 
00567575  mov dword ptr [ebp - 0x88], 3 
0056757f  mov dword ptr [ebp - 0x90], edi 
00567585  mov ecx, dword ptr [ebp - 0x30] 
00567588  lea edx, [ebp - 0x90] 
0056758e  add ecx, 0x80 
00567594  call ebx 
00567596  mov eax, dword ptr [ebp - 0x30] 
00567599  lea edx, [ebp - 0x90] 
0056759f  lea ecx, [eax + 0x90] 
005675a5  mov dword ptr [ebp - 0x88], 4 
005675af  mov dword ptr [ebp - 0x90], edi 
005675b5  call ebx 
005675b7  mov ecx, dword ptr [esi] 
005675b9  push esi 
005675ba  call dword ptr [ecx + 0x314] 
005675c0  mov edi, dword ptr [0x5ea358] 
005675c6  push eax 
005675c7  lea edx, [ebp - 0x48] 
005675ca  push edx 
005675cb  call edi 
005675cd  mov ecx, dword ptr [eax] 
005675cf  lea edx, [ebp - 0x40] 
005675d2  push edx 
005675d3  push eax 
005675d4  mov dword ptr [ebp - 0xb4], eax 
005675da  call dword ptr [ecx + 0x70] 
005675dd  test eax, eax 
005675df  jge 0x5675f6 
005675e1  mov ecx, dword ptr [ebp - 0xb4] 
005675e7  push 0x70 
005675e9  push 0x40e0fc 
005675ee  push ecx 
005675ef  push eax 
005675f0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005675f6  mov edx, dword ptr [ebp - 0x40] 
005675f9  push edx 
005675fa  call dword ptr [0x5ea518] rtcR8ValFromBstr
00567600  call dword ptr [0x5ea384] __vbaFpR8
00567606  fcomp qword ptr [0x401248] 
0056760c  mov dword ptr [ebp - 0xf4], 1 
00567616  fnstsw ax 
00567618  test ah, 0x40 
0056761b  jne 0x567627 
0056761d  mov dword ptr [ebp - 0xf4], 0 
00567627  lea ecx, [ebp - 0x40] 
0056762a  call dword ptr [0x5ea510] __vbaFreeStr
00567630  lea ecx, [ebp - 0x48] 
00567633  call dword ptr [0x5ea514] __vbaFreeObj
00567639  mov eax, dword ptr [ebp - 0xf4] 
0056763f  neg eax 
00567641  test ax, ax 
00567644  je 0x56788a 
0056764a  lea edx, [ebp - 0x90] 
00567650  lea ecx, [ebp - 0x24] 
00567653  mov dword ptr [ebp - 0x88], 0xffffffff 
0056765d  mov dword ptr [ebp - 0x90], 0xb 
00567667  call ebx 
00567669  mov eax, dword ptr [0x5e0588] 
0056766e  test eax, eax 
00567670  mov dword ptr [ebp - 0x88], 0 
0056767a  mov dword ptr [ebp - 0x90], 2 
00567684  mov ebx, 9 
00567689  jne 0x5676a0 
0056768b  push 0x5e0588 
00567690  push 0x4090f8 
00567695  call dword ptr [0x5ea460] __vbaNew2
0056769b  mov eax, dword ptr [0x5e0588] 
005676a0  mov edx, dword ptr [ebp - 0x90] 
005676a6  sub esp, 0x10 
005676a9  mov ecx, esp 
005676ab  mov dword ptr [ecx], edx 
005676ad  mov edx, dword ptr [ebp - 0x8c] 
005676b3  mov dword ptr [ecx + 4], edx 
005676b6  mov edx, dword ptr [ebp - 0x88] 
005676bc  mov dword ptr [ecx + 8], edx 
005676bf  mov edx, dword ptr [ebp - 0x84] 
005676c5  mov dword ptr [ecx + 0xc], edx 
005676c8  sub esp, 0x10 
005676cb  mov edx, esp 
005676cd  mov ecx, 2 
005676d2  mov dword ptr [edx], ecx 
005676d4  mov ecx, dword ptr [ebp - 0x9c] 
005676da  mov dword ptr [edx + 4], ecx 
005676dd  mov ecx, dword ptr [ebp - 0x94] 
005676e3  push 2 
005676e5  mov dword ptr [edx + 8], ebx 
005676e8  push 5 
005676ea  mov dword ptr [edx + 0xc], ecx 
005676ed  mov edx, dword ptr [eax] 
005676ef  push eax 
005676f0  call dword ptr [edx + 0x34c] 
005676f6  push eax 
005676f7  lea eax, [ebp - 0x48] 
005676fa  push eax 
005676fb  call edi 
005676fd  push eax 
005676fe  call dword ptr [0x5ea2e4] __vbaLateIdCall
00567704  add esp, 0x2c 
00567707  lea ecx, [ebp - 0x48] 
0056770a  call dword ptr [0x5ea514] __vbaFreeObj
00567710  mov ecx, dword ptr [esi] 
00567712  push esi 
00567713  call dword ptr [ecx + 0x350] 
00567719  push eax 
0056771a  lea edx, [ebp - 0x5c] 
0056771d  push edx 
0056771e  call edi 
00567720  push 0x40c928 
00567725  push 0 
00567727  push 4 
00567729  mov dword ptr [ebp - 0xc4], eax 
0056772f  mov eax, dword ptr [esi] 
00567731  push esi 
00567732  call dword ptr [eax + 0x3b4] 
00567738  push eax 
00567739  lea ecx, [ebp - 0x48] 
0056773c  push ecx 
0056773d  call edi 
0056773f  push eax 
00567740  lea edx, [ebp - 0x70] 
00567743  push edx 
00567744  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056774a  add esp, 0x10 
0056774d  push eax 
0056774e  call dword ptr [0x5ea3d4] __vbaCastObjVar
00567754  push eax 
00567755  lea eax, [ebp - 0x4c] 
00567758  push eax 
00567759  call edi 
0056775b  mov ebx, eax 
0056775d  lea edx, [ebp - 0x50] 
00567760  push edx 
00567761  lea eax, [ebp - 0x80] 
00567764  push eax 
00567765  mov dword ptr [ebp - 0x78], 7 
0056776c  mov dword ptr [ebp - 0x80], 2 
00567773  mov ecx, dword ptr [ebx] 
00567775  push ebx 
00567776  call dword ptr [ecx + 0x24] 
00567779  test eax, eax 
0056777b  jge 0x56778c 
0056777d  push 0x24 
0056777f  push 0x40c928 
00567784  push ebx 
00567785  push eax 
00567786  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056778c  mov eax, dword ptr [ebp - 0x50] 
0056778f  mov ecx, dword ptr [eax] 
00567791  lea edx, [ebp - 0x54] 
00567794  push edx 
00567795  push eax 
00567796  mov ebx, eax 
00567798  call dword ptr [ecx + 0x34] 
0056779b  test eax, eax 
0056779d  jge 0x5677ae 
0056779f  push 0x34 
005677a1  push 0x40c970 
005677a6  push ebx 
005677a7  push eax 
005677a8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005677ae  mov eax, dword ptr [ebp - 0x54] 
005677b1  mov ecx, dword ptr [ebp - 0xc4] 
005677b7  push eax 
005677b8  lea edx, [ebp - 0x58] 
005677bb  mov dword ptr [ebp - 0x54], 0 
005677c2  mov ebx, dword ptr [ecx] 
005677c4  push edx 
005677c5  call edi 
005677c7  push eax 
005677c8  mov dword ptr [ebp - 0xf8], ebx 
005677ce  mov ebx, dword ptr [ebp - 0xc4] 
005677d4  mov eax, dword ptr [ebp - 0xf8] 
005677da  push ebx 
005677db  call dword ptr [eax + 0x5c] 
005677de  test eax, eax 
005677e0  jge 0x5677f1 
005677e2  push 0x5c 
005677e4  push 0x40c980 
005677e9  push ebx 
005677ea  push eax 
005677eb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005677f1  lea ecx, [ebp - 0x5c] 
005677f4  push ecx 
005677f5  lea edx, [ebp - 0x58] 
005677f8  push edx 
005677f9  lea eax, [ebp - 0x50] 
005677fc  push eax 
005677fd  lea ecx, [ebp - 0x4c] 
00567800  push ecx 
00567801  lea edx, [ebp - 0x48] 
00567804  push edx 
00567805  push 5 
00567807  call dword ptr [0x5ea300] __vbaFreeObjList
0056780d  add esp, 0x18 
00567810  lea eax, [ebp - 0x80] 
00567813  push eax 
00567814  lea ecx, [ebp - 0x70] 
00567817  push ecx 
00567818  push 2 
0056781a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00567820  mov edx, dword ptr [esi] 
00567822  add esp, 0xc 
00567825  push esi 
00567826  call dword ptr [edx + 0x314] 
0056782c  push eax 
0056782d  lea eax, [ebp - 0x48] 
00567830  push eax 
00567831  call edi 
00567833  mov ebx, dword ptr [eax] 
00567835  push 1 
00567837  mov dword ptr [ebp - 0xb4], eax 
0056783d  call dword ptr [0x5ea2b8] __vbaStrI2
00567843  mov edx, eax 
00567845  lea ecx, [ebp - 0x40] 
00567848  call dword ptr [0x5ea4e8] __vbaStrMove
0056784e  mov dword ptr [ebp - 0xfc], ebx 
00567854  mov ebx, dword ptr [ebp - 0xb4] 
0056785a  mov ecx, dword ptr [ebp - 0xfc] 
00567860  push eax 
00567861  push ebx 
00567862  call dword ptr [ecx + 0x74] 
00567865  test eax, eax 
00567867  jge 0x567878 
00567869  push 0x74 
0056786b  push 0x40e0fc 
00567870  push ebx 
00567871  push eax 
00567872  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567878  lea ecx, [ebp - 0x40] 
0056787b  call dword ptr [0x5ea510] __vbaFreeStr
00567881  lea ecx, [ebp - 0x48] 
00567884  call dword ptr [0x5ea514] __vbaFreeObj
0056788a  mov edx, dword ptr [esi] 
0056788c  push esi 
0056788d  call dword ptr [edx + 0x314] 
00567893  push eax 
00567894  lea eax, [ebp - 0x48] 
00567897  push eax 
00567898  call edi 
0056789a  lea edx, [ebp - 0x40] 
0056789d  mov ebx, eax 
0056789f  mov ecx, dword ptr [ebx] 
005678a1  push edx 
005678a2  push ebx 
005678a3  call dword ptr [ecx + 0x70] 
005678a6  test eax, eax 
005678a8  jge 0x5678b9 
005678aa  push 0x70 
005678ac  push 0x40e0fc 
005678b1  push ebx 
005678b2  push eax 
005678b3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005678b9  mov eax, dword ptr [ebp - 0x40] 
005678bc  push eax 
005678bd  call dword ptr [0x5ea518] rtcR8ValFromBstr
005678c3  call dword ptr [0x5ea384] __vbaFpR8
005678c9  fcomp qword ptr [0x401250] 
005678cf  fnstsw ax 
005678d1  test ah, 0x40 
005678d4  je 0x5678dd 
005678d6  mov ebx, 1 
005678db  jmp 0x5678df 
005678dd  xor ebx, ebx 
005678df  lea ecx, [ebp - 0x40] 
005678e2  call dword ptr [0x5ea510] __vbaFreeStr
005678e8  lea ecx, [ebp - 0x48] 
005678eb  call dword ptr [0x5ea514] __vbaFreeObj
005678f1  neg ebx 
005678f3  test bx, bx 
005678f6  je 0x567d29 
005678fc  mov ecx, dword ptr [esi] 
005678fe  push esi 
005678ff  call dword ptr [ecx + 0x314] 
00567905  push eax 
00567906  lea edx, [ebp - 0x48] 
00567909  push edx 
0056790a  call edi 
0056790c  mov ebx, dword ptr [eax] 
0056790e  push 0 
00567910  mov dword ptr [ebp - 0xb4], eax 
00567916  call dword ptr [0x5ea2b8] __vbaStrI2
0056791c  mov edx, eax 
0056791e  lea ecx, [ebp - 0x40] 
00567921  call dword ptr [0x5ea4e8] __vbaStrMove
00567927  push eax 
00567928  mov dword ptr [ebp - 0x100], ebx 
0056792e  mov ebx, dword ptr [ebp - 0xb4] 
00567934  mov eax, dword ptr [ebp - 0x100] 
0056793a  push ebx 
0056793b  call dword ptr [eax + 0x74] 
0056793e  test eax, eax 
00567940  jge 0x567951 
00567942  push 0x74 
00567944  push 0x40e0fc 
00567949  push ebx 
0056794a  push eax 
0056794b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567951  lea ecx, [ebp - 0x40] 
00567954  call dword ptr [0x5ea510] __vbaFreeStr
0056795a  lea ecx, [ebp - 0x48] 
0056795d  call dword ptr [0x5ea514] __vbaFreeObj
00567963  mov ecx, dword ptr [esi] 
00567965  push esi 
00567966  call dword ptr [ecx + 0x338] 
0056796c  push eax 
0056796d  lea edx, [ebp - 0x48] 
00567970  push edx 
00567971  call edi 
00567973  lea ecx, [ebp - 0xa4] 
00567979  mov ebx, eax 
0056797b  mov eax, dword ptr [ebx] 
0056797d  push ecx 
0056797e  push ebx 
0056797f  call dword ptr [eax + 0x80] 
00567985  test eax, eax 
00567987  jge 0x56799b 
00567989  push 0x80 
0056798e  push 0x40c980 
00567993  push ebx 
00567994  push eax 
00567995  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056799b  xor ebx, ebx 
0056799d  cmp word ptr [ebp - 0xa4], bx 
005679a4  lea ecx, [ebp - 0x48] 
005679a7  sete bl 
005679aa  neg ebx 
005679ac  call dword ptr [0x5ea514] __vbaFreeObj
005679b2  test bx, bx 
005679b5  je 0x567ac8 
005679bb  mov edx, dword ptr [esi] 
005679bd  push esi 
005679be  call dword ptr [edx + 0x338] 
005679c4  push eax 
005679c5  lea eax, [ebp - 0x5c] 
005679c8  push eax 
005679c9  call edi 
005679cb  mov ecx, dword ptr [esi] 
005679cd  push 0x40c928 
005679d2  push 0 
005679d4  push 4 
005679d6  push esi 
005679d7  mov dword ptr [ebp - 0xc4], eax 
005679dd  call dword ptr [ecx + 0x3b4] 
005679e3  push eax 
005679e4  lea edx, [ebp - 0x48] 
005679e7  push edx 
005679e8  call edi 
005679ea  push eax 
005679eb  lea eax, [ebp - 0x70] 
005679ee  push eax 
005679ef  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005679f5  add esp, 0x10 
005679f8  push eax 
005679f9  call dword ptr [0x5ea3d4] __vbaCastObjVar
005679ff  push eax 
00567a00  lea ecx, [ebp - 0x4c] 
00567a03  push ecx 
00567a04  call edi 
00567a06  mov ebx, eax 
00567a08  lea eax, [ebp - 0x50] 
00567a0b  push eax 
00567a0c  lea ecx, [ebp - 0x80] 
00567a0f  push ecx 
00567a10  mov dword ptr [ebp - 0x78], 8 
00567a17  mov dword ptr [ebp - 0x80], 2 
00567a1e  mov edx, dword ptr [ebx] 
00567a20  push ebx 
00567a21  call dword ptr [edx + 0x24] 
00567a24  test eax, eax 
00567a26  jge 0x567a37 
00567a28  push 0x24 
00567a2a  push 0x40c928 
00567a2f  push ebx 
00567a30  push eax 
00567a31  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567a37  mov eax, dword ptr [ebp - 0x50] 
00567a3a  mov edx, dword ptr [eax] 
00567a3c  lea ecx, [ebp - 0x54] 
00567a3f  push ecx 
00567a40  push eax 
00567a41  mov ebx, eax 
00567a43  call dword ptr [edx + 0x34] 
00567a46  test eax, eax 
00567a48  jge 0x567a59 
00567a4a  push 0x34 
00567a4c  push 0x40c970 
00567a51  push ebx 
00567a52  push eax 
00567a53  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567a59  mov eax, dword ptr [ebp - 0x54] 
00567a5c  mov edx, dword ptr [ebp - 0xc4] 
00567a62  push eax 
00567a63  lea eax, [ebp - 0x58] 
00567a66  mov dword ptr [ebp - 0x54], 0 
00567a6d  mov ebx, dword ptr [edx] 
00567a6f  push eax 
00567a70  call edi 
00567a72  mov dword ptr [ebp - 0x104], ebx 
00567a78  mov ebx, dword ptr [ebp - 0xc4] 
00567a7e  mov ecx, dword ptr [ebp - 0x104] 
00567a84  push eax 
00567a85  push ebx 
00567a86  call dword ptr [ecx + 0x5c] 
00567a89  test eax, eax 
00567a8b  jge 0x567a9c 
00567a8d  push 0x5c 
00567a8f  push 0x40c980 
00567a94  push ebx 
00567a95  push eax 
00567a96  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567a9c  lea edx, [ebp - 0x5c] 
00567a9f  push edx 
00567aa0  lea eax, [ebp - 0x58] 
00567aa3  push eax 
00567aa4  lea ecx, [ebp - 0x50] 
00567aa7  push ecx 
00567aa8  lea edx, [ebp - 0x4c] 
00567aab  push edx 
00567aac  lea eax, [ebp - 0x48] 
00567aaf  push eax 
00567ab0  push 5 
00567ab2  call dword ptr [0x5ea300] __vbaFreeObjList
00567ab8  add esp, 0x18 
00567abb  lea ecx, [ebp - 0x80] 
00567abe  push ecx 
00567abf  lea edx, [ebp - 0x70] 
00567ac2  push edx 
00567ac3  jmp 0x567bd0 
00567ac8  mov eax, dword ptr [esi] 
00567aca  push esi 
00567acb  call dword ptr [eax + 0x338] 
00567ad1  push eax 
00567ad2  lea ecx, [ebp - 0x5c] 
00567ad5  push ecx 
00567ad6  call edi 
00567ad8  mov edx, dword ptr [esi] 
00567ada  push 0x40c928 
00567adf  push 0 
00567ae1  push 4 
00567ae3  push esi 
00567ae4  mov dword ptr [ebp - 0xc4], eax 
00567aea  call dword ptr [edx + 0x3b4] 
00567af0  push eax 
00567af1  lea eax, [ebp - 0x48] 
00567af4  push eax 
00567af5  call edi 
00567af7  push eax 
00567af8  lea ecx, [ebp - 0x70] 
00567afb  push ecx 
00567afc  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00567b02  add esp, 0x10 
00567b05  push eax 
00567b06  call dword ptr [0x5ea3d4] __vbaCastObjVar
00567b0c  push eax 
00567b0d  lea edx, [ebp - 0x4c] 
00567b10  push edx 
00567b11  call edi 
00567b13  lea ecx, [ebp - 0x50] 
00567b16  push ecx 
00567b17  lea edx, [ebp - 0x80] 
00567b1a  mov ebx, eax 
00567b1c  push edx 
00567b1d  mov dword ptr [ebp - 0x78], 5 
00567b24  mov dword ptr [ebp - 0x80], 2 
00567b2b  mov eax, dword ptr [ebx] 
00567b2d  push ebx 
00567b2e  call dword ptr [eax + 0x24] 
00567b31  test eax, eax 
00567b33  jge 0x567b44 
00567b35  push 0x24 
00567b37  push 0x40c928 
00567b3c  push ebx 
00567b3d  push eax 
00567b3e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567b44  mov eax, dword ptr [ebp - 0x50] 
00567b47  mov ecx, dword ptr [eax] 
00567b49  lea edx, [ebp - 0x54] 
00567b4c  push edx 
00567b4d  push eax 
00567b4e  mov ebx, eax 
00567b50  call dword ptr [ecx + 0x34] 
00567b53  test eax, eax 
00567b55  jge 0x567b66 
00567b57  push 0x34 
00567b59  push 0x40c970 
00567b5e  push ebx 
00567b5f  push eax 
00567b60  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567b66  mov eax, dword ptr [ebp - 0x54] 
00567b69  mov ecx, dword ptr [ebp - 0xc4] 
00567b6f  push eax 
00567b70  lea edx, [ebp - 0x58] 
00567b73  mov dword ptr [ebp - 0x54], 0 
00567b7a  mov ebx, dword ptr [ecx] 
00567b7c  push edx 
00567b7d  call edi 
00567b7f  push eax 
00567b80  mov dword ptr [ebp - 0x108], ebx 
00567b86  mov ebx, dword ptr [ebp - 0xc4] 
00567b8c  mov eax, dword ptr [ebp - 0x108] 
00567b92  push ebx 
00567b93  call dword ptr [eax + 0x5c] 
00567b96  test eax, eax 
00567b98  jge 0x567ba9 
00567b9a  push 0x5c 
00567b9c  push 0x40c980 
00567ba1  push ebx 
00567ba2  push eax 
00567ba3  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567ba9  lea ecx, [ebp - 0x5c] 
00567bac  push ecx 
00567bad  lea edx, [ebp - 0x58] 
00567bb0  push edx 
00567bb1  lea eax, [ebp - 0x50] 
00567bb4  push eax 
00567bb5  lea ecx, [ebp - 0x4c] 
00567bb8  push ecx 
00567bb9  lea edx, [ebp - 0x48] 
00567bbc  push edx 
00567bbd  push 5 
00567bbf  call dword ptr [0x5ea300] __vbaFreeObjList
00567bc5  add esp, 0x18 
00567bc8  lea eax, [ebp - 0x80] 
00567bcb  push eax 
00567bcc  lea ecx, [ebp - 0x70] 
00567bcf  push ecx 
00567bd0  push 2 
00567bd2  call dword ptr [0x5ea2f0] __vbaFreeVarList
00567bd8  mov edx, dword ptr [esi] 
00567bda  add esp, 0xc 
00567bdd  push esi 
00567bde  call dword ptr [edx + 0x350] 
00567be4  push eax 
00567be5  lea eax, [ebp - 0x5c] 
00567be8  push eax 
00567be9  call edi 
00567beb  mov ecx, dword ptr [esi] 
00567bed  push 0x40c928 
00567bf2  push 0 
00567bf4  push 4 
00567bf6  push esi 
00567bf7  mov dword ptr [ebp - 0xc4], eax 
00567bfd  call dword ptr [ecx + 0x3b4] 
00567c03  push eax 
00567c04  lea edx, [ebp - 0x48] 
00567c07  push edx 
00567c08  call edi 
00567c0a  push eax 
00567c0b  lea eax, [ebp - 0x70] 
00567c0e  push eax 
00567c0f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00567c15  add esp, 0x10 
00567c18  push eax 
00567c19  call dword ptr [0x5ea3d4] __vbaCastObjVar
00567c1f  push eax 
00567c20  lea ecx, [ebp - 0x4c] 
00567c23  push ecx 
00567c24  call edi 
00567c26  mov ebx, eax 
00567c28  lea eax, [ebp - 0x50] 
00567c2b  push eax 
00567c2c  lea ecx, [ebp - 0x80] 
00567c2f  push ecx 
00567c30  mov dword ptr [ebp - 0x78], 6 
00567c37  mov dword ptr [ebp - 0x80], 2 
00567c3e  mov edx, dword ptr [ebx] 
00567c40  push ebx 
00567c41  call dword ptr [edx + 0x24] 
00567c44  test eax, eax 
00567c46  jge 0x567c57 
00567c48  push 0x24 
00567c4a  push 0x40c928 
00567c4f  push ebx 
00567c50  push eax 
00567c51  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567c57  mov eax, dword ptr [ebp - 0x50] 
00567c5a  mov edx, dword ptr [eax] 
00567c5c  lea ecx, [ebp - 0x54] 
00567c5f  push ecx 
00567c60  push eax 
00567c61  mov ebx, eax 
00567c63  call dword ptr [edx + 0x34] 
00567c66  test eax, eax 
00567c68  jge 0x567c79 
00567c6a  push 0x34 
00567c6c  push 0x40c970 
00567c71  push ebx 
00567c72  push eax 
00567c73  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567c79  mov eax, dword ptr [ebp - 0x54] 
00567c7c  mov edx, dword ptr [ebp - 0xc4] 
00567c82  push eax 
00567c83  lea eax, [ebp - 0x58] 
00567c86  mov dword ptr [ebp - 0x54], 0 
00567c8d  mov ebx, dword ptr [edx] 
00567c8f  push eax 
00567c90  call edi 
00567c92  mov dword ptr [ebp - 0x10c], ebx 
00567c98  mov ebx, dword ptr [ebp - 0xc4] 
00567c9e  mov ecx, dword ptr [ebp - 0x10c] 
00567ca4  push eax 
00567ca5  push ebx 
00567ca6  call dword ptr [ecx + 0x5c] 
00567ca9  test eax, eax 
00567cab  jge 0x567cbc 
00567cad  push 0x5c 
00567caf  push 0x40c980 
00567cb4  push ebx 
00567cb5  push eax 
00567cb6  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567cbc  lea edx, [ebp - 0x5c] 
00567cbf  push edx 
00567cc0  lea eax, [ebp - 0x58] 
00567cc3  push eax 
00567cc4  lea ecx, [ebp - 0x50] 
00567cc7  push ecx 
00567cc8  lea edx, [ebp - 0x4c] 
00567ccb  push edx 
00567ccc  lea eax, [ebp - 0x48] 
00567ccf  push eax 
00567cd0  push 5 
00567cd2  call dword ptr [0x5ea300] __vbaFreeObjList
00567cd8  add esp, 0x18 
00567cdb  lea ecx, [ebp - 0x80] 
00567cde  push ecx 
00567cdf  lea edx, [ebp - 0x70] 
00567ce2  push edx 
00567ce3  push 2 
00567ce5  call dword ptr [0x5ea2f0] __vbaFreeVarList
00567ceb  mov eax, dword ptr [esi] 
00567ced  add esp, 0xc 
00567cf0  push esi 
00567cf1  call dword ptr [eax + 0x314] 
00567cf7  push eax 
00567cf8  lea ecx, [ebp - 0x48] 
00567cfb  push ecx 
00567cfc  call edi 
00567cfe  mov esi, eax 
00567d00  mov edx, dword ptr [esi] 
00567d02  push 0 
00567d04  push esi 
00567d05  call dword ptr [edx + 0x5c] 
00567d08  test eax, eax 
00567d0a  jge 0x567d1b 
00567d0c  push 0x5c 
00567d0e  push 0x40e0fc 
00567d13  push esi 
00567d14  push eax 
00567d15  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567d1b  lea ecx, [ebp - 0x48] 
00567d1e  call dword ptr [0x5ea514] __vbaFreeObj
00567d24  jmp 0x567f50 
00567d29  mov eax, dword ptr [esi] 
00567d2b  push esi 
00567d2c  call dword ptr [eax + 0x314] 
00567d32  push eax 
00567d33  lea ecx, [ebp - 0x48] 
00567d36  push ecx 
00567d37  call edi 
00567d39  mov ebx, eax 
00567d3b  mov edx, dword ptr [ebx] 
00567d3d  lea eax, [ebp - 0x40] 
00567d40  push eax 
00567d41  push ebx 
00567d42  call dword ptr [edx + 0x70] 
00567d45  test eax, eax 
00567d47  jge 0x567d58 
00567d49  push 0x70 
00567d4b  push 0x40e0fc 
00567d50  push ebx 
00567d51  push eax 
00567d52  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567d58  mov ecx, dword ptr [ebp - 0x40] 
00567d5b  push ecx 
00567d5c  call dword ptr [0x5ea518] rtcR8ValFromBstr
00567d62  fstp qword ptr [ebp - 0xb0] 
00567d68  mov edx, dword ptr [esi] 
00567d6a  push esi 
00567d6b  call dword ptr [edx + 0x338] 
00567d71  push eax 
00567d72  lea eax, [ebp - 0x60] 
00567d75  push eax 
00567d76  call edi 
00567d78  mov ecx, dword ptr [esi] 
00567d7a  push 0x40c928 
00567d7f  push 0 
00567d81  push 4 
00567d83  push esi 
00567d84  mov dword ptr [ebp - 0xd0], eax 
00567d8a  call dword ptr [ecx + 0x3b4] 
00567d90  push eax 
00567d91  lea edx, [ebp - 0x4c] 
00567d94  push edx 
00567d95  call edi 
00567d97  push eax 
00567d98  lea eax, [ebp - 0x70] 
00567d9b  push eax 
00567d9c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00567da2  add esp, 0x10 
00567da5  push eax 
00567da6  call dword ptr [0x5ea3d4] __vbaCastObjVar
00567dac  push eax 
00567dad  lea ecx, [ebp - 0x50] 
00567db0  push ecx 
00567db1  call edi 
00567db3  fld qword ptr [ebp - 0xb0] 
00567db9  mov dword ptr [ebp - 0xc0], eax 
00567dbf  call dword ptr [0x5ea4cc] __vbaFpI4
00567dc5  mov ebx, eax 
00567dc7  cmp ebx, 0xc 
00567dca  jb 0x567dd2 
00567dcc  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
00567dd2  mov eax, dword ptr [ebp - 0xc0] 
00567dd8  mov edx, dword ptr [eax] 
00567dda  lea ecx, [ebp - 0x54] 
00567ddd  push ecx 
00567dde  mov ecx, dword ptr [ebp - 0x30] 
00567de1  shl ebx, 4 
00567de4  add ebx, ecx 
00567de6  push ebx 
00567de7  push eax 
00567de8  call dword ptr [edx + 0x24] 
00567deb  test eax, eax 
00567ded  jge 0x567e04 
00567def  mov edx, dword ptr [ebp - 0xc0] 
00567df5  push 0x24 
00567df7  push 0x40c928 
00567dfc  push edx 
00567dfd  push eax 
00567dfe  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567e04  mov eax, dword ptr [ebp - 0x54] 
00567e07  mov ecx, dword ptr [eax] 
00567e09  lea edx, [ebp - 0x58] 
00567e0c  push edx 
00567e0d  push eax 
00567e0e  mov ebx, eax 
00567e10  call dword ptr [ecx + 0x34] 
00567e13  test eax, eax 
00567e15  jge 0x567e26 
00567e17  push 0x34 
00567e19  push 0x40c970 
00567e1e  push ebx 
00567e1f  push eax 
00567e20  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567e26  mov eax, dword ptr [ebp - 0x58] 
00567e29  mov ecx, dword ptr [ebp - 0xd0] 
00567e2f  push eax 
00567e30  lea edx, [ebp - 0x5c] 
00567e33  mov dword ptr [ebp - 0x58], 0 
00567e3a  mov ebx, dword ptr [ecx] 
00567e3c  push edx 
00567e3d  call edi 
00567e3f  push eax 
00567e40  mov dword ptr [ebp - 0x110], ebx 
00567e46  mov ebx, dword ptr [ebp - 0xd0] 
00567e4c  mov eax, dword ptr [ebp - 0x110] 
00567e52  push ebx 
00567e53  call dword ptr [eax + 0x5c] 
00567e56  test eax, eax 
00567e58  jge 0x567e69 
00567e5a  push 0x5c 
00567e5c  push 0x40c980 
00567e61  push ebx 
00567e62  push eax 
00567e63  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567e69  lea ecx, [ebp - 0x40] 
00567e6c  call dword ptr [0x5ea510] __vbaFreeStr
00567e72  lea ecx, [ebp - 0x60] 
00567e75  push ecx 
00567e76  lea edx, [ebp - 0x5c] 
00567e79  push edx 
00567e7a  lea eax, [ebp - 0x54] 
00567e7d  push eax 
00567e7e  lea ecx, [ebp - 0x50] 
00567e81  push ecx 
00567e82  lea edx, [ebp - 0x4c] 
00567e85  push edx 
00567e86  lea eax, [ebp - 0x48] 
00567e89  push eax 
00567e8a  push 6 
00567e8c  call dword ptr [0x5ea300] __vbaFreeObjList
00567e92  add esp, 0x1c 
00567e95  lea ecx, [ebp - 0x70] 
00567e98  call dword ptr [0x5ea2d8] __vbaFreeVar
00567e9e  mov ecx, dword ptr [esi] 
00567ea0  push esi 
00567ea1  call dword ptr [ecx + 0x314] 
00567ea7  push eax 
00567ea8  lea edx, [ebp - 0x4c] 
00567eab  push edx 
00567eac  call edi 
00567eae  mov ebx, eax 
00567eb0  mov eax, dword ptr [esi] 
00567eb2  push esi 
00567eb3  call dword ptr [eax + 0x314] 
00567eb9  push eax 
00567eba  lea ecx, [ebp - 0x48] 
00567ebd  push ecx 
00567ebe  call edi 
00567ec0  mov esi, eax 
00567ec2  mov edx, dword ptr [esi] 
00567ec4  lea eax, [ebp - 0x40] 
00567ec7  push eax 
00567ec8  push esi 
00567ec9  call dword ptr [edx + 0x70] 
00567ecc  test eax, eax 
00567ece  jge 0x567edf 
00567ed0  push 0x70 
00567ed2  push 0x40e0fc 
00567ed7  push esi 
00567ed8  push eax 
00567ed9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567edf  mov ecx, dword ptr [ebp - 0x40] 
00567ee2  mov esi, dword ptr [ebx] 
00567ee4  push ecx 
00567ee5  call dword ptr [0x5ea518] rtcR8ValFromBstr
00567eeb  fsub qword ptr [0x401258] 
00567ef1  sub esp, 8 
00567ef4  fnstsw ax 
00567ef6  test al, 0xd 
00567ef8  jne 0x567fee 
00567efe  fstp qword ptr [esp] 
00567f01  call dword ptr [0x5ea3ec] __vbaStrR8
00567f07  mov edx, eax 
00567f09  lea ecx, [ebp - 0x44] 
00567f0c  call dword ptr [0x5ea4e8] __vbaStrMove
00567f12  push eax 
00567f13  push ebx 
00567f14  call dword ptr [esi + 0x74] 
00567f17  test eax, eax 
00567f19  jge 0x567f2a 
00567f1b  push 0x74 
00567f1d  push 0x40e0fc 
00567f22  push ebx 
00567f23  push eax 
00567f24  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567f2a  lea edx, [ebp - 0x44] 
00567f2d  push edx 
00567f2e  lea eax, [ebp - 0x40] 
00567f31  push eax 
00567f32  push 2 
00567f34  call dword ptr [0x5ea484] __vbaFreeStrList
00567f3a  add esp, 0xc 
00567f3d  lea ecx, [ebp - 0x4c] 
00567f40  push ecx 
00567f41  lea edx, [ebp - 0x48] 
00567f44  push edx 
00567f45  push 2 
00567f47  call dword ptr [0x5ea300] __vbaFreeObjList
00567f4d  add esp, 0xc 
00567f50  mov dword ptr [ebp - 4], 0 
00567f57  wait  
00567f58  push 0x567fcf 
00567f5d  jmp 0x567fad 
00567f5f  lea eax, [ebp - 0x44] 
00567f62  push eax 
00567f63  lea ecx, [ebp - 0x40] 
00567f66  push ecx 
00567f67  push 2 
00567f69  call dword ptr [0x5ea484] __vbaFreeStrList
00567f6f  add esp, 0xc 
00567f72  lea edx, [ebp - 0x60] 
00567f75  push edx 
00567f76  lea eax, [ebp - 0x5c] 
00567f79  push eax 
00567f7a  lea ecx, [ebp - 0x58] 
00567f7d  push ecx 
00567f7e  lea edx, [ebp - 0x54] 
00567f81  push edx 
00567f82  lea eax, [ebp - 0x50] 
00567f85  push eax 
00567f86  lea ecx, [ebp - 0x4c] 
00567f89  push ecx 
00567f8a  lea edx, [ebp - 0x48] 
00567f8d  push edx 
00567f8e  push 7 
00567f90  call dword ptr [0x5ea300] __vbaFreeObjList
00567f96  add esp, 0x20 
00567f99  lea eax, [ebp - 0x80] 
00567f9c  push eax 
00567f9d  lea ecx, [ebp - 0x70] 
00567fa0  push ecx 
00567fa1  push 2 
00567fa3  call dword ptr [0x5ea2f0] __vbaFreeVarList
00567fa9  add esp, 0xc 
00567fac  ret  
00567fad  lea ecx, [ebp - 0x24] 
00567fb0  call dword ptr [0x5ea2d8] __vbaFreeVar
00567fb6  lea eax, [ebp - 0xa8] 
00567fbc  push eax 
00567fbd  lea edx, [ebp - 0x3c] 
00567fc0  push 0 
00567fc2  mov dword ptr [ebp - 0xa8], edx 
00567fc8  call dword ptr [0x5ea330] __vbaAryDestruct
00567fce  ret  
00567fcf  mov eax, dword ptr [ebp + 8] 
00567fd2  mov ecx, dword ptr [eax] 
00567fd4  push eax 
00567fd5  call dword ptr [ecx + 8] 
00567fd8  mov ecx, dword ptr [ebp - 0x14] 
00567fdb  mov eax, dword ptr [ebp - 4] 
00567fde  pop edi 
00567fdf  pop esi 
00567fe0  mov dword ptr fs:[0], ecx 
00567fe7  pop ebx 
00567fe8  mov esp, ebp 
00567fea  pop ebp 
00567feb  ret 4 
00567fee  jmp 0x40237c 
00567ff3  nop  
00567ff4  nop  
00567ff5  nop  
00567ff6  nop  
00567ff7  nop  
00567ff8  nop  
00567ff9  nop  
00567ffa  nop  
00567ffb  nop  
00567ffc  nop  
00567ffd  nop  
00567ffe  nop  
00567fff  nop  
