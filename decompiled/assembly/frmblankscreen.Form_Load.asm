00556560  push ebp 
00556561  mov ebp, esp 
00556563  sub esp, 0xc 
00556566  push 0x402376 
0055656b  mov eax, dword ptr fs:[0] 
00556571  push eax 
00556572  mov dword ptr fs:[0], esp 
00556579  sub esp, 0x94 
0055657f  push ebx 
00556580  push esi 
00556581  mov esi, dword ptr [ebp + 8] 
00556584  push edi 
00556585  mov eax, esi 
00556587  and esi, 0xfffffffe 
0055658a  mov ecx, dword ptr [esi] 
0055658c  mov dword ptr [ebp - 0xc], esp 
0055658f  and eax, 1 
00556592  mov dword ptr [ebp - 8], 0x401098 
00556599  push esi 
0055659a  mov dword ptr [ebp - 4], eax 
0055659d  mov dword ptr [ebp + 8], esi 
005565a0  call dword ptr [ecx + 4] 
005565a3  mov edx, dword ptr [esi] 
005565a5  xor ebx, ebx 
005565a7  push 3 
005565a9  push esi 
005565aa  mov dword ptr [ebp - 0x18], ebx 
005565ad  mov dword ptr [ebp - 0x1c], ebx 
005565b0  mov dword ptr [ebp - 0x20], ebx 
005565b3  mov dword ptr [ebp - 0x24], ebx 
005565b6  mov dword ptr [ebp - 0x28], ebx 
005565b9  mov dword ptr [ebp - 0x2c], ebx 
005565bc  mov dword ptr [ebp - 0x30], ebx 
005565bf  mov dword ptr [ebp - 0x34], ebx 
005565c2  mov dword ptr [ebp - 0x38], ebx 
005565c5  mov dword ptr [ebp - 0x48], ebx 
005565c8  mov dword ptr [ebp - 0x58], ebx 
005565cb  mov dword ptr [ebp - 0x68], ebx 
005565ce  mov dword ptr [ebp - 0x78], ebx 
005565d1  mov dword ptr [ebp - 0x7c], ebx 
005565d4  call dword ptr [edx + 0x114] 
005565da  cmp eax, ebx 
005565dc  jge 0x5565f0 
005565de  push 0x114 
005565e3  push 0x40d7d4 
005565e8  push esi 
005565e9  push eax 
005565ea  call dword ptr [0x5ea324] __vbaHresultCheckObj
005565f0  mov eax, dword ptr [esi] 
005565f2  push esi 
005565f3  call dword ptr [eax + 0x2fc] 
005565f9  mov edi, dword ptr [0x5ea358] 
005565ff  push eax 
00556600  lea ecx, [ebp - 0x38] 
00556603  push ecx 
00556604  call edi 
00556606  mov dword ptr [ebp - 0x90], eax 
0055660c  cmp dword ptr [0x5e136c], ebx 
00556612  jne 0x556624 
00556614  push 0x5e136c 
00556619  push 0x40c8e8 
0055661e  call dword ptr [0x5ea460] __vbaNew2
00556624  mov eax, dword ptr [0x5e05d8] 
00556629  cmp eax, ebx 
0055662b  mov edx, dword ptr [0x5e136c] 
00556631  mov dword ptr [ebp - 0x88], edx 
00556637  jne 0x55664e 
00556639  push 0x5e05d8 
0055663e  push 0x403f60 
00556643  call dword ptr [0x5ea460] __vbaNew2
00556649  mov eax, dword ptr [0x5e05d8] 
0055664e  mov ecx, dword ptr [eax] 
00556650  push eax 
00556651  call dword ptr [ecx + 0x304] 
00556657  push eax 
00556658  lea edx, [ebp - 0x2c] 
0055665b  push edx 
0055665c  call edi 
0055665e  lea ecx, [ebp - 0x18] 
00556661  mov edi, eax 
00556663  mov eax, dword ptr [edi] 
00556665  push ecx 
00556666  push edi 
00556667  call dword ptr [eax + 0x1b8] 
0055666d  cmp eax, ebx 
0055666f  jge 0x556683 
00556671  push 0x1b8 
00556676  push 0x40d8e0 
0055667b  push edi 
0055667c  push eax 
0055667d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00556683  mov edx, dword ptr [0x5e0074] 
00556689  mov edi, dword ptr [0x5ea318] 
0055668f  push edx 
00556690  push 0x40d824 
00556695  call edi 
00556697  mov ebx, dword ptr [0x5ea4e8] 
0055669d  mov edx, eax 
0055669f  lea ecx, [ebp - 0x1c] 
005566a2  call ebx 
005566a4  push eax 
005566a5  mov eax, dword ptr [ebp - 0x18] 
005566a8  push eax 
005566a9  call edi 
005566ab  mov edx, eax 
005566ad  lea ecx, [ebp - 0x20] 
005566b0  call ebx 
005566b2  xor ecx, ecx 
005566b4  mov cx, word ptr [0x5e0088] 
005566bb  push eax 
005566bc  push ecx 
005566bd  call dword ptr [0x5ea2b8] __vbaStrI2
005566c3  mov edx, eax 
005566c5  lea ecx, [ebp - 0x24] 
005566c8  call ebx 
005566ca  push eax 
005566cb  call edi 
005566cd  mov edx, eax 
005566cf  lea ecx, [ebp - 0x28] 
005566d2  call ebx 
005566d4  push eax 
005566d5  push 0x40d8f4 
005566da  call edi 
005566dc  mov edi, dword ptr [ebp - 0x88] 
005566e2  lea ebx, [ebp - 0x30] 
005566e5  push ebx 
005566e6  sub esp, 0x10 
005566e9  mov ecx, 8 
005566ee  mov ebx, esp 
005566f0  mov dword ptr [ebx], ecx 
005566f2  mov dword ptr [ebp - 0x48], ecx 
005566f5  mov ecx, dword ptr [ebp - 0x44] 
005566f8  mov dword ptr [ebx + 4], ecx 
005566fb  mov dword ptr [ebp - 0x40], eax 
005566fe  mov edx, dword ptr [edi] 
00556700  mov dword ptr [ebx + 8], eax 
00556703  mov eax, dword ptr [ebp - 0x3c] 
00556706  push edi 
00556707  mov dword ptr [ebx + 0xc], eax 
0055670a  call dword ptr [edx + 0x3c] 
0055670d  test eax, eax 
0055670f  jge 0x556720 
00556711  push 0x3c 
00556713  push 0x40c8d8 
00556718  push edi 
00556719  push eax 
0055671a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00556720  mov eax, dword ptr [ebp - 0x30] 
00556723  mov ecx, dword ptr [ebp - 0x90] 
00556729  mov ebx, dword ptr [0x5ea358] 
0055672f  push eax 
00556730  lea edx, [ebp - 0x34] 
00556733  mov dword ptr [ebp - 0x30], 0 
0055673a  mov edi, dword ptr [ecx] 
0055673c  push edx 
0055673d  call ebx 
0055673f  push eax 
00556740  mov dword ptr [ebp - 0xa4], edi 
00556746  mov edi, dword ptr [ebp - 0x90] 
0055674c  mov eax, dword ptr [ebp - 0xa4] 
00556752  push edi 
00556753  call dword ptr [eax + 0x5c] 
00556756  test eax, eax 
00556758  jge 0x556769 
0055675a  push 0x5c 
0055675c  push 0x40c980 
00556761  push edi 
00556762  push eax 
00556763  call dword ptr [0x5ea324] __vbaHresultCheckObj
00556769  lea ecx, [ebp - 0x28] 
0055676c  push ecx 
0055676d  lea edx, [ebp - 0x24] 
00556770  push edx 
00556771  lea eax, [ebp - 0x20] 
00556774  push eax 
00556775  lea ecx, [ebp - 0x18] 
00556778  push ecx 
00556779  lea edx, [ebp - 0x1c] 
0055677c  push edx 
0055677d  push 5 
0055677f  call dword ptr [0x5ea484] __vbaFreeStrList
00556785  add esp, 0x18 
00556788  lea eax, [ebp - 0x38] 
0055678b  push eax 
0055678c  lea ecx, [ebp - 0x34] 
0055678f  push ecx 
00556790  lea edx, [ebp - 0x2c] 
00556793  push edx 
00556794  push 3 
00556796  call dword ptr [0x5ea300] __vbaFreeObjList
0055679c  add esp, 0x10 
0055679f  lea ecx, [ebp - 0x48] 
005567a2  call dword ptr [0x5ea2d8] __vbaFreeVar
005567a8  mov eax, dword ptr [esi] 
005567aa  push esi 
005567ab  call dword ptr [eax + 0x2fc] 
005567b1  push eax 
005567b2  lea ecx, [ebp - 0x30] 
005567b5  push ecx 
005567b6  call ebx 
005567b8  mov edx, dword ptr [esi] 
005567ba  push esi 
005567bb  mov dword ptr [ebp - 0x88], eax 
005567c1  call dword ptr [edx + 0x2fc] 
005567c7  push eax 
005567c8  lea eax, [ebp - 0x2c] 
005567cb  push eax 
005567cc  call ebx 
005567ce  lea edx, [ebp - 0x7c] 
005567d1  mov edi, eax 
005567d3  mov ecx, dword ptr [edi] 
005567d5  push edx 
005567d6  push edi 
005567d7  call dword ptr [ecx + 0x78] 
005567da  test eax, eax 
005567dc  jge 0x5567ed 
005567de  push 0x78 
005567e0  push 0x40c980 
005567e5  push edi 
005567e6  push eax 
005567e7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005567ed  fld dword ptr [ebp - 0x7c] 
005567f0  mov edi, dword ptr [ebp - 0x88] 
005567f6  fsub dword ptr [0x401090] 
005567fc  mov ecx, dword ptr [edi] 
005567fe  push ecx 
005567ff  fnstsw ax 
00556801  test al, 0xd 
00556803  jne 0x556b46 
00556809  fstp dword ptr [esp] 
0055680c  push edi 
0055680d  call dword ptr [ecx + 0x7c] 
00556810  test eax, eax 
00556812  jge 0x556823 
00556814  push 0x7c 
00556816  push 0x40c980 
0055681b  push edi 
0055681c  push eax 
0055681d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00556823  lea edx, [ebp - 0x30] 
00556826  push edx 
00556827  lea eax, [ebp - 0x2c] 
0055682a  push eax 
0055682b  push 2 
0055682d  call dword ptr [0x5ea300] __vbaFreeObjList
00556833  mov ecx, dword ptr [esi] 
00556835  add esp, 0xc 
00556838  push esi 
00556839  call dword ptr [ecx + 0x2fc] 
0055683f  push eax 
00556840  lea edx, [ebp - 0x2c] 
00556843  push edx 
00556844  call ebx 
00556846  fild dword ptr [0x5e01b0] 
0055684c  mov edi, eax 
0055684e  mov eax, dword ptr [edi] 
00556850  fstp dword ptr [ebp - 0xa8] 
00556856  mov ecx, dword ptr [ebp - 0xa8] 
0055685c  push ecx 
0055685d  push edi 
0055685e  call dword ptr [eax + 0x6c] 
00556861  test eax, eax 
00556863  jge 0x556874 
00556865  push 0x6c 
00556867  push 0x40c980 
0055686c  push edi 
0055686d  push eax 
0055686e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00556874  lea ecx, [ebp - 0x2c] 
00556877  call dword ptr [0x5ea514] __vbaFreeObj
0055687d  mov edx, dword ptr [esi] 
0055687f  push esi 
00556880  call dword ptr [edx + 0x2fc] 
00556886  push eax 
00556887  lea eax, [ebp - 0x2c] 
0055688a  push eax 
0055688b  call ebx 
0055688d  mov edi, eax 
0055688f  mov ebx, dword ptr [edi] 
00556891  push 0x5e01a0 
00556896  call dword ptr [0x5ea3e0] __vbaR4Var
0055689c  push ecx 
0055689d  fstp dword ptr [esp] 
005568a0  push edi 
005568a1  call dword ptr [ebx + 0x64] 
005568a4  test eax, eax 
005568a6  jge 0x5568bb 
005568a8  mov ebx, dword ptr [0x5ea324] 
005568ae  push 0x64 
005568b0  push 0x40c980 
005568b5  push edi 
005568b6  push eax 
005568b7  call ebx 
005568b9  jmp 0x5568c1 
005568bb  mov ebx, dword ptr [0x5ea324] 
005568c1  lea ecx, [ebp - 0x2c] 
005568c4  call dword ptr [0x5ea514] __vbaFreeObj
005568ca  cmp word ptr [0x5e0088], 0x400 
005568d3  jne 0x55694b 
005568d5  mov edi, dword ptr [0x5ea4b0] 
005568db  push 0x5e01a0 
005568e0  lea ecx, [ebp - 0x68] 
005568e3  mov eax, 2 
005568e8  push ecx 
005568e9  lea edx, [ebp - 0x48] 
005568ec  push edx 
005568ed  mov dword ptr [ebp - 0x60], 0x16a 
005568f4  mov dword ptr [ebp - 0x68], eax 
005568f7  mov dword ptr [ebp - 0x70], 0x42 
005568fe  mov dword ptr [ebp - 0x78], eax 
00556901  call edi 
00556903  push eax 
00556904  lea eax, [ebp - 0x78] 
00556907  push eax 
00556908  lea ecx, [ebp - 0x58] 
0055690b  push ecx 
0055690c  call edi 
0055690e  push eax 
0055690f  call dword ptr [0x5ea2e8] __vbaStrVarMove
00556915  mov edi, dword ptr [0x5ea4e8] 
0055691b  mov edx, eax 
0055691d  mov ecx, 0x5e0048 
00556922  call edi 
00556924  lea edx, [ebp - 0x58] 
00556927  push edx 
00556928  lea eax, [ebp - 0x48] 
0055692b  push eax 
0055692c  push 2 
0055692e  call dword ptr [0x5ea2f0] __vbaFreeVarList
00556934  mov ecx, dword ptr [0x5e01b0] 
0055693a  add esp, 0xc 
0055693d  add ecx, 0x28 
00556940  jo 0x556b4b 
00556946  add ecx, 0x32 
00556949  jmp 0x556994 
0055694b  push 0x5e01a0 
00556950  lea edx, [ebp - 0x68] 
00556953  push edx 
00556954  lea eax, [ebp - 0x48] 
00556957  push eax 
00556958  mov dword ptr [ebp - 0x60], 0x116 
0055695f  mov dword ptr [ebp - 0x68], 2 
00556966  call dword ptr [0x5ea4b0] __vbaVarAdd
0055696c  push eax 
0055696d  call dword ptr [0x5ea2e8] __vbaStrVarMove
00556973  mov edi, dword ptr [0x5ea4e8] 
00556979  mov edx, eax 
0055697b  mov ecx, 0x5e0048 
00556980  call edi 
00556982  lea ecx, [ebp - 0x48] 
00556985  call dword ptr [0x5ea2d8] __vbaFreeVar
0055698b  mov ecx, dword ptr [0x5e01b0] 
00556991  add ecx, 0x1f 
00556994  jo 0x556b4b 
0055699a  push ecx 
0055699b  call dword ptr [0x5ea2c8] __vbaStrI4
005569a1  mov edx, eax 
005569a3  mov ecx, 0x5e004c 
005569a8  call edi 
005569aa  mov eax, dword ptr [0x5e136c] 
005569af  test eax, eax 
005569b1  jne 0x5569c3 
005569b3  push 0x5e136c 
005569b8  push 0x40c8e8 
005569bd  call dword ptr [0x5ea460] __vbaNew2
005569c3  mov edi, dword ptr [0x5e136c] 
005569c9  mov edx, dword ptr [edi] 
005569cb  lea eax, [ebp - 0x2c] 
005569ce  push eax 
005569cf  push edi 
005569d0  call dword ptr [edx + 0x18] 
005569d3  test eax, eax 
005569d5  jge 0x5569e2 
005569d7  push 0x18 
005569d9  push 0x40c8d8 
005569de  push edi 
005569df  push eax 
005569e0  call ebx 
005569e2  mov eax, dword ptr [ebp - 0x2c] 
005569e5  mov ecx, dword ptr [eax] 
005569e7  lea edx, [ebp - 0x7c] 
005569ea  push edx 
005569eb  push eax 
005569ec  mov edi, eax 
005569ee  call dword ptr [ecx + 0x98] 
005569f4  test eax, eax 
005569f6  jge 0x556a06 
005569f8  push 0x98 
005569fd  push 0x40d900 
00556a02  push edi 
00556a03  push eax 
00556a04  call ebx 
00556a06  mov ecx, dword ptr [ebp - 0x7c] 
00556a09  mov eax, dword ptr [esi] 
00556a0b  push ecx 
00556a0c  push esi 
00556a0d  call dword ptr [eax + 0x84] 
00556a13  test eax, eax 
00556a15  jge 0x556a25 
00556a17  push 0x84 
00556a1c  push 0x40d7d4 
00556a21  push esi 
00556a22  push eax 
00556a23  call ebx 
00556a25  lea ecx, [ebp - 0x2c] 
00556a28  call dword ptr [0x5ea514] __vbaFreeObj
00556a2e  mov eax, dword ptr [0x5e136c] 
00556a33  test eax, eax 
00556a35  jne 0x556a47 
00556a37  push 0x5e136c 
00556a3c  push 0x40c8e8 
00556a41  call dword ptr [0x5ea460] __vbaNew2
00556a47  mov edi, dword ptr [0x5e136c] 
00556a4d  mov edx, dword ptr [edi] 
00556a4f  lea eax, [ebp - 0x2c] 
00556a52  push eax 
00556a53  push edi 
00556a54  call dword ptr [edx + 0x18] 
00556a57  test eax, eax 
00556a59  jge 0x556a66 
00556a5b  push 0x18 
00556a5d  push 0x40c8d8 
00556a62  push edi 
00556a63  push eax 
00556a64  call ebx 
00556a66  mov eax, dword ptr [ebp - 0x2c] 
00556a69  mov ecx, dword ptr [eax] 
00556a6b  lea edx, [ebp - 0x7c] 
00556a6e  push edx 
00556a6f  push eax 
00556a70  mov edi, eax 
00556a72  call dword ptr [ecx + 0x50] 
00556a75  test eax, eax 
00556a77  jge 0x556a84 
00556a79  push 0x50 
00556a7b  push 0x40d900 
00556a80  push edi 
00556a81  push eax 
00556a82  call ebx 
00556a84  mov ecx, dword ptr [ebp - 0x7c] 
00556a87  mov eax, dword ptr [esi] 
00556a89  push ecx 
00556a8a  push esi 
00556a8b  call dword ptr [eax + 0x8c] 
00556a91  test eax, eax 
00556a93  jge 0x556aa3 
00556a95  push 0x8c 
00556a9a  push 0x40d7d4 
00556a9f  push esi 
00556aa0  push eax 
00556aa1  call ebx 
00556aa3  lea ecx, [ebp - 0x2c] 
00556aa6  call dword ptr [0x5ea514] __vbaFreeObj
00556aac  mov edx, dword ptr [esi] 
00556aae  push 0 
00556ab0  push esi 
00556ab1  call dword ptr [edx + 0x94] 
00556ab7  test eax, eax 
00556ab9  jge 0x556ac9 
00556abb  push 0x94 
00556ac0  push 0x40d7d4 
00556ac5  push esi 
00556ac6  push eax 
00556ac7  call ebx 
00556ac9  mov dword ptr [ebp - 4], 0 
00556ad0  wait  
00556ad1  push 0x556b27 
00556ad6  jmp 0x556b26 
00556ad8  lea eax, [ebp - 0x28] 
00556adb  push eax 
00556adc  lea ecx, [ebp - 0x24] 
00556adf  push ecx 
00556ae0  lea edx, [ebp - 0x20] 
00556ae3  push edx 
00556ae4  lea eax, [ebp - 0x1c] 
00556ae7  push eax 
00556ae8  lea ecx, [ebp - 0x18] 
00556aeb  push ecx 
00556aec  push 5 
00556aee  call dword ptr [0x5ea484] __vbaFreeStrList
00556af4  add esp, 0x18 
00556af7  lea edx, [ebp - 0x38] 
00556afa  push edx 
00556afb  lea eax, [ebp - 0x34] 
00556afe  push eax 
00556aff  lea ecx, [ebp - 0x30] 
00556b02  push ecx 
00556b03  lea edx, [ebp - 0x2c] 
00556b06  push edx 
00556b07  push 4 
00556b09  call dword ptr [0x5ea300] __vbaFreeObjList
00556b0f  add esp, 0x14 
00556b12  lea eax, [ebp - 0x58] 
00556b15  push eax 
00556b16  lea ecx, [ebp - 0x48] 
00556b19  push ecx 
00556b1a  push 2 
00556b1c  call dword ptr [0x5ea2f0] __vbaFreeVarList
00556b22  add esp, 0xc 
00556b25  ret  
00556b26  ret  
00556b27  mov eax, dword ptr [ebp + 8] 
00556b2a  mov edx, dword ptr [eax] 
00556b2c  push eax 
00556b2d  call dword ptr [edx + 8] 
00556b30  mov ecx, dword ptr [ebp - 0x14] 
00556b33  mov eax, dword ptr [ebp - 4] 
00556b36  pop edi 
00556b37  pop esi 
00556b38  mov dword ptr fs:[0], ecx 
00556b3f  pop ebx 
00556b40  mov esp, ebp 
00556b42  pop ebp 
00556b43  ret 4 
00556b46  jmp 0x40237c 
00556b4b  call dword ptr [0x5ea458] __vbaErrorOverflow
00556b51  nop  
00556b52  nop  
00556b53  nop  
00556b54  nop  
00556b55  nop  
00556b56  nop  
00556b57  nop  
00556b58  nop  
00556b59  nop  
00556b5a  nop  
00556b5b  nop  
00556b5c  nop  
00556b5d  nop  
00556b5e  nop  
00556b5f  nop  
