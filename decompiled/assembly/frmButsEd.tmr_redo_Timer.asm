00569590  push ebp 
00569591  mov ebp, esp 
00569593  sub esp, 0xc 
00569596  push 0x402376 
0056959b  mov eax, dword ptr fs:[0] 
005695a1  push eax 
005695a2  mov dword ptr fs:[0], esp 
005695a9  sub esp, 0xec 
005695af  push ebx 
005695b0  push esi 
005695b1  mov esi, dword ptr [ebp + 8] 
005695b4  push edi 
005695b5  mov eax, esi 
005695b7  and esi, 0xfffffffe 
005695ba  mov ecx, dword ptr [esi] 
005695bc  mov dword ptr [ebp - 0xc], esp 
005695bf  and eax, 1 
005695c2  mov dword ptr [ebp - 8], 0x401388 
005695c9  push esi 
005695ca  mov dword ptr [ebp - 4], eax 
005695cd  mov dword ptr [ebp + 8], esi 
005695d0  call dword ptr [ecx + 4] 
005695d3  xor ebx, ebx 
005695d5  push 0x40eba0 
005695da  lea edx, [ebp - 0x2c] 
005695dd  push edx 
005695de  mov dword ptr [ebp - 0x30], ebx 
005695e1  mov dword ptr [ebp - 0x34], ebx 
005695e4  mov dword ptr [ebp - 0x38], ebx 
005695e7  mov dword ptr [ebp - 0x3c], ebx 
005695ea  mov dword ptr [ebp - 0x40], ebx 
005695ed  mov dword ptr [ebp - 0x44], ebx 
005695f0  mov dword ptr [ebp - 0x48], ebx 
005695f3  mov dword ptr [ebp - 0x4c], ebx 
005695f6  mov dword ptr [ebp - 0x50], ebx 
005695f9  mov dword ptr [ebp - 0x60], ebx 
005695fc  mov dword ptr [ebp - 0x70], ebx 
005695ff  mov dword ptr [ebp - 0x80], ebx 
00569602  mov dword ptr [ebp - 0x90], ebx 
00569608  mov dword ptr [ebp - 0x94], ebx 
0056960e  call dword ptr [0x5ea3d8] __vbaAryConstruct
00569614  mov eax, dword ptr [ebp - 0x20] 
00569617  mov word ptr [eax + 2], 2 
0056961d  mov ecx, dword ptr [ebp - 0x20] 
00569620  mov word ptr [ecx + 4], 3 
00569626  mov edx, dword ptr [ebp - 0x20] 
00569629  mov word ptr [edx + 6], 4 
0056962f  mov ecx, dword ptr [ebp - 0x20] 
00569632  mov eax, 5 
00569637  mov word ptr [ecx + 8], ax 
0056963b  mov edx, dword ptr [ebp - 0x20] 
0056963e  mov word ptr [edx + 0xa], ax 
00569642  mov ecx, dword ptr [ebp - 0x20] 
00569645  mov word ptr [ecx + 0xc], ax 
00569649  mov edx, dword ptr [esi] 
0056964b  push esi 
0056964c  call dword ptr [edx + 0x318] 
00569652  mov edi, dword ptr [0x5ea358] 
00569658  push eax 
00569659  lea eax, [ebp - 0x38] 
0056965c  push eax 
0056965d  call edi 
0056965f  mov ecx, dword ptr [eax] 
00569661  lea edx, [ebp - 0x30] 
00569664  push edx 
00569665  push eax 
00569666  mov dword ptr [ebp - 0xa0], eax 
0056966c  call dword ptr [ecx + 0x70] 
0056966f  cmp eax, ebx 
00569671  jge 0x569688 
00569673  mov ecx, dword ptr [ebp - 0xa0] 
00569679  push 0x70 
0056967b  push 0x40e0fc 
00569680  push ecx 
00569681  push eax 
00569682  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569688  mov edx, dword ptr [ebp - 0x30] 
0056968b  push edx 
0056968c  call dword ptr [0x5ea518] rtcR8ValFromBstr
00569692  call dword ptr [0x5ea384] __vbaFpR8
00569698  fcomp qword ptr [0x401248] 
0056969e  mov dword ptr [ebp - 0xe0], 1 
005696a8  fnstsw ax 
005696aa  test ah, 0x40 
005696ad  jne 0x5696b5 
005696af  mov dword ptr [ebp - 0xe0], ebx 
005696b5  lea ecx, [ebp - 0x30] 
005696b8  call dword ptr [0x5ea510] __vbaFreeStr
005696be  lea ecx, [ebp - 0x38] 
005696c1  call dword ptr [0x5ea514] __vbaFreeObj
005696c7  mov eax, dword ptr [ebp - 0xe0] 
005696cd  neg eax 
005696cf  test ax, ax 
005696d2  je 0x5698e6 
005696d8  mov eax, dword ptr [esi] 
005696da  push esi 
005696db  call dword ptr [eax + 0x354] 
005696e1  push eax 
005696e2  lea ecx, [ebp - 0x4c] 
005696e5  push ecx 
005696e6  call edi 
005696e8  mov edx, dword ptr [esi] 
005696ea  push 0x40c928 
005696ef  push ebx 
005696f0  push 4 
005696f2  push esi 
005696f3  mov dword ptr [ebp - 0xb0], eax 
005696f9  call dword ptr [edx + 0x3b8] 
005696ff  push eax 
00569700  lea eax, [ebp - 0x38] 
00569703  push eax 
00569704  call edi 
00569706  push eax 
00569707  lea ecx, [ebp - 0x60] 
0056970a  push ecx 
0056970b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00569711  add esp, 0x10 
00569714  push eax 
00569715  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056971b  push eax 
0056971c  lea edx, [ebp - 0x3c] 
0056971f  push edx 
00569720  call edi 
00569722  lea ecx, [ebp - 0x40] 
00569725  push ecx 
00569726  lea edx, [ebp - 0x70] 
00569729  mov ebx, eax 
0056972b  push edx 
0056972c  mov dword ptr [ebp - 0x68], 7 
00569733  mov dword ptr [ebp - 0x70], 2 
0056973a  mov eax, dword ptr [ebx] 
0056973c  push ebx 
0056973d  call dword ptr [eax + 0x24] 
00569740  test eax, eax 
00569742  jge 0x569753 
00569744  push 0x24 
00569746  push 0x40c928 
0056974b  push ebx 
0056974c  push eax 
0056974d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569753  mov eax, dword ptr [ebp - 0x40] 
00569756  mov ecx, dword ptr [eax] 
00569758  lea edx, [ebp - 0x44] 
0056975b  push edx 
0056975c  push eax 
0056975d  mov ebx, eax 
0056975f  call dword ptr [ecx + 0x34] 
00569762  test eax, eax 
00569764  jge 0x569775 
00569766  push 0x34 
00569768  push 0x40c970 
0056976d  push ebx 
0056976e  push eax 
0056976f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569775  mov eax, dword ptr [ebp - 0x44] 
00569778  mov ecx, dword ptr [ebp - 0xb0] 
0056977e  push eax 
0056977f  lea edx, [ebp - 0x48] 
00569782  mov dword ptr [ebp - 0x44], 0 
00569789  mov ebx, dword ptr [ecx] 
0056978b  push edx 
0056978c  call edi 
0056978e  push eax 
0056978f  mov dword ptr [ebp - 0xe4], ebx 
00569795  mov ebx, dword ptr [ebp - 0xb0] 
0056979b  mov eax, dword ptr [ebp - 0xe4] 
005697a1  push ebx 
005697a2  call dword ptr [eax + 0x5c] 
005697a5  test eax, eax 
005697a7  jge 0x5697b8 
005697a9  push 0x5c 
005697ab  push 0x40c980 
005697b0  push ebx 
005697b1  push eax 
005697b2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005697b8  lea ecx, [ebp - 0x4c] 
005697bb  push ecx 
005697bc  lea edx, [ebp - 0x48] 
005697bf  push edx 
005697c0  lea eax, [ebp - 0x40] 
005697c3  push eax 
005697c4  lea ecx, [ebp - 0x3c] 
005697c7  push ecx 
005697c8  lea edx, [ebp - 0x38] 
005697cb  push edx 
005697cc  push 5 
005697ce  call dword ptr [0x5ea300] __vbaFreeObjList
005697d4  add esp, 0x18 
005697d7  lea eax, [ebp - 0x70] 
005697da  push eax 
005697db  lea ecx, [ebp - 0x60] 
005697de  push ecx 
005697df  push 2 
005697e1  call dword ptr [0x5ea2f0] __vbaFreeVarList
005697e7  mov edx, dword ptr [esi] 
005697e9  add esp, 0xc 
005697ec  push esi 
005697ed  call dword ptr [edx + 0x318] 
005697f3  push eax 
005697f4  lea eax, [ebp - 0x38] 
005697f7  push eax 
005697f8  call edi 
005697fa  mov ebx, dword ptr [eax] 
005697fc  push 1 
005697fe  mov dword ptr [ebp - 0xa0], eax 
00569804  call dword ptr [0x5ea2b8] __vbaStrI2
0056980a  mov edx, eax 
0056980c  lea ecx, [ebp - 0x30] 
0056980f  call dword ptr [0x5ea4e8] __vbaStrMove
00569815  mov dword ptr [ebp - 0xe8], ebx 
0056981b  mov ebx, dword ptr [ebp - 0xa0] 
00569821  mov ecx, dword ptr [ebp - 0xe8] 
00569827  push eax 
00569828  push ebx 
00569829  call dword ptr [ecx + 0x74] 
0056982c  test eax, eax 
0056982e  jge 0x56983f 
00569830  push 0x74 
00569832  push 0x40e0fc 
00569837  push ebx 
00569838  push eax 
00569839  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056983f  lea ecx, [ebp - 0x30] 
00569842  call dword ptr [0x5ea510] __vbaFreeStr
00569848  mov ebx, dword ptr [0x5ea514] 
0056984e  lea ecx, [ebp - 0x38] 
00569851  call ebx 
00569853  mov eax, dword ptr [0x5e0588] 
00569858  test eax, eax 
0056985a  mov dword ptr [ebp - 0x78], 0 
00569861  mov dword ptr [ebp - 0x80], 2 
00569868  jne 0x56987f 
0056986a  push 0x5e0588 
0056986f  push 0x4090f8 
00569874  call dword ptr [0x5ea460] __vbaNew2
0056987a  mov eax, dword ptr [0x5e0588] 
0056987f  mov ecx, dword ptr [ebp - 0x80] 
00569882  sub esp, 0x10 
00569885  mov edx, esp 
00569887  mov dword ptr [edx], ecx 
00569889  mov ecx, dword ptr [ebp - 0x7c] 
0056988c  mov dword ptr [edx + 4], ecx 
0056988f  mov ecx, dword ptr [ebp - 0x78] 
00569892  mov dword ptr [edx + 8], ecx 
00569895  mov ecx, dword ptr [ebp - 0x74] 
00569898  mov dword ptr [edx + 0xc], ecx 
0056989b  sub esp, 0x10 
0056989e  mov edx, esp 
005698a0  mov ecx, 2 
005698a5  mov dword ptr [edx], ecx 
005698a7  mov ecx, dword ptr [ebp - 0x8c] 
005698ad  mov dword ptr [edx + 4], ecx 
005698b0  mov ecx, 0x16 
005698b5  mov dword ptr [edx + 8], ecx 
005698b8  mov ecx, dword ptr [ebp - 0x84] 
005698be  push 2 
005698c0  push 5 
005698c2  mov dword ptr [edx + 0xc], ecx 
005698c5  mov edx, dword ptr [eax] 
005698c7  push eax 
005698c8  call dword ptr [edx + 0x34c] 
005698ce  push eax 
005698cf  lea eax, [ebp - 0x38] 
005698d2  push eax 
005698d3  call edi 
005698d5  push eax 
005698d6  call dword ptr [0x5ea2e4] __vbaLateIdCall
005698dc  add esp, 0x2c 
005698df  lea ecx, [ebp - 0x38] 
005698e2  call ebx 
005698e4  xor ebx, ebx 
005698e6  mov ecx, dword ptr [esi] 
005698e8  push esi 
005698e9  call dword ptr [ecx + 0x318] 
005698ef  push eax 
005698f0  lea edx, [ebp - 0x38] 
005698f3  push edx 
005698f4  call edi 
005698f6  mov ecx, dword ptr [eax] 
005698f8  lea edx, [ebp - 0x30] 
005698fb  push edx 
005698fc  push eax 
005698fd  mov dword ptr [ebp - 0xa0], eax 
00569903  call dword ptr [ecx + 0x70] 
00569906  cmp eax, ebx 
00569908  jge 0x56991f 
0056990a  mov ecx, dword ptr [ebp - 0xa0] 
00569910  push 0x70 
00569912  push 0x40e0fc 
00569917  push ecx 
00569918  push eax 
00569919  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056991f  mov edx, dword ptr [ebp - 0x30] 
00569922  push edx 
00569923  call dword ptr [0x5ea518] rtcR8ValFromBstr
00569929  call dword ptr [0x5ea384] __vbaFpR8
0056992f  fcomp qword ptr [0x401268] 
00569935  mov dword ptr [ebp - 0xec], 1 
0056993f  fnstsw ax 
00569941  test ah, 0x40 
00569944  jne 0x56994c 
00569946  mov dword ptr [ebp - 0xec], ebx 
0056994c  lea ecx, [ebp - 0x30] 
0056994f  call dword ptr [0x5ea510] __vbaFreeStr
00569955  lea ecx, [ebp - 0x38] 
00569958  call dword ptr [0x5ea514] __vbaFreeObj
0056995e  mov eax, dword ptr [ebp - 0xec] 
00569964  neg eax 
00569966  test ax, ax 
00569969  je 0x569db6 
0056996f  mov eax, dword ptr [esi] 
00569971  push esi 
00569972  call dword ptr [eax + 0x318] 
00569978  push eax 
00569979  lea ecx, [ebp - 0x38] 
0056997c  push ecx 
0056997d  call edi 
0056997f  mov edx, dword ptr [eax] 
00569981  push ebx 
00569982  mov dword ptr [ebp - 0xa0], eax 
00569988  mov dword ptr [ebp - 0xf0], edx 
0056998e  call dword ptr [0x5ea2b8] __vbaStrI2
00569994  mov edx, eax 
00569996  lea ecx, [ebp - 0x30] 
00569999  call dword ptr [0x5ea4e8] __vbaStrMove
0056999f  mov ebx, dword ptr [ebp - 0xa0] 
005699a5  mov edx, dword ptr [ebp - 0xf0] 
005699ab  push eax 
005699ac  push ebx 
005699ad  call dword ptr [edx + 0x74] 
005699b0  test eax, eax 
005699b2  jge 0x5699c3 
005699b4  push 0x74 
005699b6  push 0x40e0fc 
005699bb  push ebx 
005699bc  push eax 
005699bd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005699c3  lea ecx, [ebp - 0x30] 
005699c6  call dword ptr [0x5ea510] __vbaFreeStr
005699cc  lea ecx, [ebp - 0x38] 
005699cf  call dword ptr [0x5ea514] __vbaFreeObj
005699d5  mov eax, dword ptr [0x5e0588] 
005699da  test eax, eax 
005699dc  jne 0x5699ee 
005699de  push 0x5e0588 
005699e3  push 0x4090f8 
005699e8  call dword ptr [0x5ea460] __vbaNew2
005699ee  mov ebx, dword ptr [0x5e0588] 
005699f4  mov eax, dword ptr [ebx] 
005699f6  lea ecx, [ebp - 0x60] 
005699f9  push ecx 
005699fa  push ebx 
005699fb  call dword ptr [eax + 0x704] 
00569a01  test eax, eax 
00569a03  jge 0x569a17 
00569a05  push 0x704 
00569a0a  push 0x40cc9c 
00569a0f  push ebx 
00569a10  push eax 
00569a11  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569a17  lea edx, [ebp - 0x60] 
00569a1a  push edx 
00569a1b  lea eax, [ebp - 0x80] 
00569a1e  push eax 
00569a1f  mov dword ptr [ebp - 0x78], 0xffffffff 
00569a26  mov dword ptr [ebp - 0x80], 0x800b 
00569a2d  call dword ptr [0x5ea3c0] __vbaVarTstEq
00569a33  lea ecx, [ebp - 0x60] 
00569a36  mov bx, ax 
00569a39  call dword ptr [0x5ea2d8] __vbaFreeVar
00569a3f  test bx, bx 
00569a42  je 0x569b55 
00569a48  mov ecx, dword ptr [esi] 
00569a4a  push esi 
00569a4b  call dword ptr [ecx + 0x33c] 
00569a51  push eax 
00569a52  lea edx, [ebp - 0x4c] 
00569a55  push edx 
00569a56  call edi 
00569a58  push 0x40c928 
00569a5d  push 0 
00569a5f  push 4 
00569a61  mov dword ptr [ebp - 0xb0], eax 
00569a67  mov eax, dword ptr [esi] 
00569a69  push esi 
00569a6a  call dword ptr [eax + 0x3b8] 
00569a70  push eax 
00569a71  lea ecx, [ebp - 0x38] 
00569a74  push ecx 
00569a75  call edi 
00569a77  push eax 
00569a78  lea edx, [ebp - 0x60] 
00569a7b  push edx 
00569a7c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00569a82  add esp, 0x10 
00569a85  push eax 
00569a86  call dword ptr [0x5ea3d4] __vbaCastObjVar
00569a8c  push eax 
00569a8d  lea eax, [ebp - 0x3c] 
00569a90  push eax 
00569a91  call edi 
00569a93  mov ebx, eax 
00569a95  lea edx, [ebp - 0x40] 
00569a98  push edx 
00569a99  lea eax, [ebp - 0x70] 
00569a9c  push eax 
00569a9d  mov dword ptr [ebp - 0x68], 8 
00569aa4  mov dword ptr [ebp - 0x70], 2 
00569aab  mov ecx, dword ptr [ebx] 
00569aad  push ebx 
00569aae  call dword ptr [ecx + 0x24] 
00569ab1  test eax, eax 
00569ab3  jge 0x569ac4 
00569ab5  push 0x24 
00569ab7  push 0x40c928 
00569abc  push ebx 
00569abd  push eax 
00569abe  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569ac4  mov eax, dword ptr [ebp - 0x40] 
00569ac7  mov ecx, dword ptr [eax] 
00569ac9  lea edx, [ebp - 0x44] 
00569acc  push edx 
00569acd  push eax 
00569ace  mov ebx, eax 
00569ad0  call dword ptr [ecx + 0x34] 
00569ad3  test eax, eax 
00569ad5  jge 0x569ae6 
00569ad7  push 0x34 
00569ad9  push 0x40c970 
00569ade  push ebx 
00569adf  push eax 
00569ae0  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569ae6  mov eax, dword ptr [ebp - 0x44] 
00569ae9  mov ecx, dword ptr [ebp - 0xb0] 
00569aef  push eax 
00569af0  lea edx, [ebp - 0x48] 
00569af3  mov dword ptr [ebp - 0x44], 0 
00569afa  mov ebx, dword ptr [ecx] 
00569afc  push edx 
00569afd  call edi 
00569aff  push eax 
00569b00  mov dword ptr [ebp - 0xf4], ebx 
00569b06  mov ebx, dword ptr [ebp - 0xb0] 
00569b0c  mov eax, dword ptr [ebp - 0xf4] 
00569b12  push ebx 
00569b13  call dword ptr [eax + 0x5c] 
00569b16  test eax, eax 
00569b18  jge 0x569b29 
00569b1a  push 0x5c 
00569b1c  push 0x40c980 
00569b21  push ebx 
00569b22  push eax 
00569b23  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569b29  lea ecx, [ebp - 0x4c] 
00569b2c  push ecx 
00569b2d  lea edx, [ebp - 0x48] 
00569b30  push edx 
00569b31  lea eax, [ebp - 0x40] 
00569b34  push eax 
00569b35  lea ecx, [ebp - 0x3c] 
00569b38  push ecx 
00569b39  lea edx, [ebp - 0x38] 
00569b3c  push edx 
00569b3d  push 5 
00569b3f  call dword ptr [0x5ea300] __vbaFreeObjList
00569b45  add esp, 0x18 
00569b48  lea eax, [ebp - 0x70] 
00569b4b  push eax 
00569b4c  lea ecx, [ebp - 0x60] 
00569b4f  push ecx 
00569b50  jmp 0x569c5d 
00569b55  mov edx, dword ptr [esi] 
00569b57  push esi 
00569b58  call dword ptr [edx + 0x33c] 
00569b5e  push eax 
00569b5f  lea eax, [ebp - 0x4c] 
00569b62  push eax 
00569b63  call edi 
00569b65  mov ecx, dword ptr [esi] 
00569b67  push 0x40c928 
00569b6c  push 0 
00569b6e  push 4 
00569b70  push esi 
00569b71  mov dword ptr [ebp - 0xb0], eax 
00569b77  call dword ptr [ecx + 0x3b8] 
00569b7d  push eax 
00569b7e  lea edx, [ebp - 0x38] 
00569b81  push edx 
00569b82  call edi 
00569b84  push eax 
00569b85  lea eax, [ebp - 0x60] 
00569b88  push eax 
00569b89  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00569b8f  add esp, 0x10 
00569b92  push eax 
00569b93  call dword ptr [0x5ea3d4] __vbaCastObjVar
00569b99  push eax 
00569b9a  lea ecx, [ebp - 0x3c] 
00569b9d  push ecx 
00569b9e  call edi 
00569ba0  mov ebx, eax 
00569ba2  lea eax, [ebp - 0x40] 
00569ba5  push eax 
00569ba6  lea ecx, [ebp - 0x70] 
00569ba9  push ecx 
00569baa  mov dword ptr [ebp - 0x68], 1 
00569bb1  mov dword ptr [ebp - 0x70], 2 
00569bb8  mov edx, dword ptr [ebx] 
00569bba  push ebx 
00569bbb  call dword ptr [edx + 0x24] 
00569bbe  test eax, eax 
00569bc0  jge 0x569bd1 
00569bc2  push 0x24 
00569bc4  push 0x40c928 
00569bc9  push ebx 
00569bca  push eax 
00569bcb  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569bd1  mov eax, dword ptr [ebp - 0x40] 
00569bd4  mov edx, dword ptr [eax] 
00569bd6  lea ecx, [ebp - 0x44] 
00569bd9  push ecx 
00569bda  push eax 
00569bdb  mov ebx, eax 
00569bdd  call dword ptr [edx + 0x34] 
00569be0  test eax, eax 
00569be2  jge 0x569bf3 
00569be4  push 0x34 
00569be6  push 0x40c970 
00569beb  push ebx 
00569bec  push eax 
00569bed  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569bf3  mov eax, dword ptr [ebp - 0x44] 
00569bf6  mov edx, dword ptr [ebp - 0xb0] 
00569bfc  push eax 
00569bfd  lea eax, [ebp - 0x48] 
00569c00  mov dword ptr [ebp - 0x44], 0 
00569c07  mov ebx, dword ptr [edx] 
00569c09  push eax 
00569c0a  call edi 
00569c0c  mov dword ptr [ebp - 0xf8], ebx 
00569c12  mov ebx, dword ptr [ebp - 0xb0] 
00569c18  mov ecx, dword ptr [ebp - 0xf8] 
00569c1e  push eax 
00569c1f  push ebx 
00569c20  call dword ptr [ecx + 0x5c] 
00569c23  test eax, eax 
00569c25  jge 0x569c36 
00569c27  push 0x5c 
00569c29  push 0x40c980 
00569c2e  push ebx 
00569c2f  push eax 
00569c30  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569c36  lea edx, [ebp - 0x4c] 
00569c39  push edx 
00569c3a  lea eax, [ebp - 0x48] 
00569c3d  push eax 
00569c3e  lea ecx, [ebp - 0x40] 
00569c41  push ecx 
00569c42  lea edx, [ebp - 0x3c] 
00569c45  push edx 
00569c46  lea eax, [ebp - 0x38] 
00569c49  push eax 
00569c4a  push 5 
00569c4c  call dword ptr [0x5ea300] __vbaFreeObjList
00569c52  add esp, 0x18 
00569c55  lea ecx, [ebp - 0x70] 
00569c58  push ecx 
00569c59  lea edx, [ebp - 0x60] 
00569c5c  push edx 
00569c5d  push 2 
00569c5f  call dword ptr [0x5ea2f0] __vbaFreeVarList
00569c65  mov eax, dword ptr [esi] 
00569c67  add esp, 0xc 
00569c6a  push esi 
00569c6b  call dword ptr [eax + 0x354] 
00569c71  push eax 
00569c72  lea ecx, [ebp - 0x4c] 
00569c75  push ecx 
00569c76  call edi 
00569c78  mov edx, dword ptr [esi] 
00569c7a  push 0x40c928 
00569c7f  push 0 
00569c81  push 4 
00569c83  push esi 
00569c84  mov dword ptr [ebp - 0xb0], eax 
00569c8a  call dword ptr [edx + 0x3b8] 
00569c90  push eax 
00569c91  lea eax, [ebp - 0x38] 
00569c94  push eax 
00569c95  call edi 
00569c97  push eax 
00569c98  lea ecx, [ebp - 0x60] 
00569c9b  push ecx 
00569c9c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00569ca2  add esp, 0x10 
00569ca5  push eax 
00569ca6  call dword ptr [0x5ea3d4] __vbaCastObjVar
00569cac  push eax 
00569cad  lea edx, [ebp - 0x3c] 
00569cb0  push edx 
00569cb1  call edi 
00569cb3  lea ecx, [ebp - 0x40] 
00569cb6  push ecx 
00569cb7  lea edx, [ebp - 0x70] 
00569cba  mov ebx, eax 
00569cbc  push edx 
00569cbd  mov dword ptr [ebp - 0x68], 6 
00569cc4  mov dword ptr [ebp - 0x70], 2 
00569ccb  mov eax, dword ptr [ebx] 
00569ccd  push ebx 
00569cce  call dword ptr [eax + 0x24] 
00569cd1  test eax, eax 
00569cd3  jge 0x569ce4 
00569cd5  push 0x24 
00569cd7  push 0x40c928 
00569cdc  push ebx 
00569cdd  push eax 
00569cde  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569ce4  mov eax, dword ptr [ebp - 0x40] 
00569ce7  mov ecx, dword ptr [eax] 
00569ce9  lea edx, [ebp - 0x44] 
00569cec  push edx 
00569ced  push eax 
00569cee  mov ebx, eax 
00569cf0  call dword ptr [ecx + 0x34] 
00569cf3  test eax, eax 
00569cf5  jge 0x569d06 
00569cf7  push 0x34 
00569cf9  push 0x40c970 
00569cfe  push ebx 
00569cff  push eax 
00569d00  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569d06  mov eax, dword ptr [ebp - 0x44] 
00569d09  mov ecx, dword ptr [ebp - 0xb0] 
00569d0f  push eax 
00569d10  lea edx, [ebp - 0x48] 
00569d13  mov dword ptr [ebp - 0x44], 0 
00569d1a  mov ebx, dword ptr [ecx] 
00569d1c  push edx 
00569d1d  call edi 
00569d1f  push eax 
00569d20  mov dword ptr [ebp - 0xfc], ebx 
00569d26  mov ebx, dword ptr [ebp - 0xb0] 
00569d2c  mov eax, dword ptr [ebp - 0xfc] 
00569d32  push ebx 
00569d33  call dword ptr [eax + 0x5c] 
00569d36  test eax, eax 
00569d38  jge 0x569d49 
00569d3a  push 0x5c 
00569d3c  push 0x40c980 
00569d41  push ebx 
00569d42  push eax 
00569d43  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569d49  lea ecx, [ebp - 0x4c] 
00569d4c  push ecx 
00569d4d  lea edx, [ebp - 0x48] 
00569d50  push edx 
00569d51  lea eax, [ebp - 0x40] 
00569d54  push eax 
00569d55  lea ecx, [ebp - 0x3c] 
00569d58  push ecx 
00569d59  lea edx, [ebp - 0x38] 
00569d5c  push edx 
00569d5d  push 5 
00569d5f  call dword ptr [0x5ea300] __vbaFreeObjList
00569d65  add esp, 0x18 
00569d68  lea eax, [ebp - 0x70] 
00569d6b  push eax 
00569d6c  lea ecx, [ebp - 0x60] 
00569d6f  push ecx 
00569d70  push 2 
00569d72  call dword ptr [0x5ea2f0] __vbaFreeVarList
00569d78  mov edx, dword ptr [esi] 
00569d7a  add esp, 0xc 
00569d7d  push esi 
00569d7e  call dword ptr [edx + 0x318] 
00569d84  push eax 
00569d85  lea eax, [ebp - 0x38] 
00569d88  push eax 
00569d89  call edi 
00569d8b  mov esi, eax 
00569d8d  mov ecx, dword ptr [esi] 
00569d8f  push 0 
00569d91  push esi 
00569d92  call dword ptr [ecx + 0x5c] 
00569d95  test eax, eax 
00569d97  jge 0x569da8 
00569d99  push 0x5c 
00569d9b  push 0x40e0fc 
00569da0  push esi 
00569da1  push eax 
00569da2  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569da8  lea ecx, [ebp - 0x38] 
00569dab  call dword ptr [0x5ea514] __vbaFreeObj
00569db1  jmp 0x56a001 
00569db6  mov edx, dword ptr [esi] 
00569db8  push esi 
00569db9  call dword ptr [edx + 0x318] 
00569dbf  push eax 
00569dc0  lea eax, [ebp - 0x38] 
00569dc3  push eax 
00569dc4  call edi 
00569dc6  mov ecx, dword ptr [eax] 
00569dc8  lea edx, [ebp - 0x30] 
00569dcb  push edx 
00569dcc  push eax 
00569dcd  mov dword ptr [ebp - 0xa0], eax 
00569dd3  call dword ptr [ecx + 0x70] 
00569dd6  cmp eax, ebx 
00569dd8  jge 0x569def 
00569dda  mov ecx, dword ptr [ebp - 0xa0] 
00569de0  push 0x70 
00569de2  push 0x40e0fc 
00569de7  push ecx 
00569de8  push eax 
00569de9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569def  mov edx, dword ptr [ebp - 0x30] 
00569df2  push edx 
00569df3  call dword ptr [0x5ea518] rtcR8ValFromBstr
00569df9  fstp qword ptr [ebp - 0x9c] 
00569dff  mov eax, dword ptr [esi] 
00569e01  push esi 
00569e02  call dword ptr [eax + 0x33c] 
00569e08  push eax 
00569e09  lea ecx, [ebp - 0x50] 
00569e0c  push ecx 
00569e0d  call edi 
00569e0f  mov edx, dword ptr [esi] 
00569e11  push 0x40c928 
00569e16  push ebx 
00569e17  push 4 
00569e19  push esi 
00569e1a  mov dword ptr [ebp - 0xbc], eax 
00569e20  call dword ptr [edx + 0x3b8] 
00569e26  push eax 
00569e27  lea eax, [ebp - 0x3c] 
00569e2a  push eax 
00569e2b  call edi 
00569e2d  push eax 
00569e2e  lea ecx, [ebp - 0x60] 
00569e31  push ecx 
00569e32  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00569e38  add esp, 0x10 
00569e3b  push eax 
00569e3c  call dword ptr [0x5ea3d4] __vbaCastObjVar
00569e42  push eax 
00569e43  lea edx, [ebp - 0x40] 
00569e46  push edx 
00569e47  call edi 
00569e49  fld qword ptr [ebp - 0x9c] 
00569e4f  mov dword ptr [ebp - 0xac], eax 
00569e55  call dword ptr [0x5ea4cc] __vbaFpI4
00569e5b  cmp eax, 7 
00569e5e  mov dword ptr [ebp - 0xa8], eax 
00569e64  jb 0x569e72 
00569e66  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
00569e6c  mov eax, dword ptr [ebp - 0xa8] 
00569e72  mov ecx, dword ptr [ebp - 0x20] 
00569e75  lea edx, [ecx + eax*2] 
00569e78  mov eax, dword ptr [ebp - 0xac] 
00569e7e  mov dword ptr [ebp - 0x78], edx 
00569e81  lea edx, [ebp - 0x44] 
00569e84  push edx 
00569e85  lea edx, [ebp - 0x80] 
00569e88  push edx 
00569e89  mov dword ptr [ebp - 0x80], 0x4002 
00569e90  mov ecx, dword ptr [eax] 
00569e92  push eax 
00569e93  call dword ptr [ecx + 0x24] 
00569e96  cmp eax, ebx 
00569e98  jge 0x569eaf 
00569e9a  mov ecx, dword ptr [ebp - 0xac] 
00569ea0  push 0x24 
00569ea2  push 0x40c928 
00569ea7  push ecx 
00569ea8  push eax 
00569ea9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569eaf  mov eax, dword ptr [ebp - 0x44] 
00569eb2  mov edx, dword ptr [eax] 
00569eb4  lea ecx, [ebp - 0x48] 
00569eb7  push ecx 
00569eb8  push eax 
00569eb9  mov dword ptr [ebp - 0xb4], eax 
00569ebf  call dword ptr [edx + 0x34] 
00569ec2  cmp eax, ebx 
00569ec4  jge 0x569edb 
00569ec6  mov edx, dword ptr [ebp - 0xb4] 
00569ecc  push 0x34 
00569ece  push 0x40c970 
00569ed3  push edx 
00569ed4  push eax 
00569ed5  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569edb  mov eax, dword ptr [ebp - 0x48] 
00569ede  mov ecx, dword ptr [ebp - 0xbc] 
00569ee4  push eax 
00569ee5  lea edx, [ebp - 0x4c] 
00569ee8  mov dword ptr [ebp - 0x48], ebx 
00569eeb  mov ebx, dword ptr [ecx] 
00569eed  push edx 
00569eee  call edi 
00569ef0  push eax 
00569ef1  mov dword ptr [ebp - 0x100], ebx 
00569ef7  mov ebx, dword ptr [ebp - 0xbc] 
00569efd  mov eax, dword ptr [ebp - 0x100] 
00569f03  push ebx 
00569f04  call dword ptr [eax + 0x5c] 
00569f07  test eax, eax 
00569f09  jge 0x569f1a 
00569f0b  push 0x5c 
00569f0d  push 0x40c980 
00569f12  push ebx 
00569f13  push eax 
00569f14  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569f1a  lea ecx, [ebp - 0x30] 
00569f1d  call dword ptr [0x5ea510] __vbaFreeStr
00569f23  lea ecx, [ebp - 0x50] 
00569f26  push ecx 
00569f27  lea edx, [ebp - 0x4c] 
00569f2a  push edx 
00569f2b  lea eax, [ebp - 0x44] 
00569f2e  push eax 
00569f2f  lea ecx, [ebp - 0x40] 
00569f32  push ecx 
00569f33  lea edx, [ebp - 0x3c] 
00569f36  push edx 
00569f37  lea eax, [ebp - 0x38] 
00569f3a  push eax 
00569f3b  push 6 
00569f3d  call dword ptr [0x5ea300] __vbaFreeObjList
00569f43  add esp, 0x1c 
00569f46  lea ecx, [ebp - 0x60] 
00569f49  call dword ptr [0x5ea2d8] __vbaFreeVar
00569f4f  mov ecx, dword ptr [esi] 
00569f51  push esi 
00569f52  call dword ptr [ecx + 0x318] 
00569f58  push eax 
00569f59  lea edx, [ebp - 0x3c] 
00569f5c  push edx 
00569f5d  call edi 
00569f5f  mov ebx, eax 
00569f61  mov eax, dword ptr [esi] 
00569f63  push esi 
00569f64  call dword ptr [eax + 0x318] 
00569f6a  push eax 
00569f6b  lea ecx, [ebp - 0x38] 
00569f6e  push ecx 
00569f6f  call edi 
00569f71  mov esi, eax 
00569f73  mov edx, dword ptr [esi] 
00569f75  lea eax, [ebp - 0x30] 
00569f78  push eax 
00569f79  push esi 
00569f7a  call dword ptr [edx + 0x70] 
00569f7d  test eax, eax 
00569f7f  jge 0x569f90 
00569f81  push 0x70 
00569f83  push 0x40e0fc 
00569f88  push esi 
00569f89  push eax 
00569f8a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569f90  mov ecx, dword ptr [ebp - 0x30] 
00569f93  mov esi, dword ptr [ebx] 
00569f95  push ecx 
00569f96  call dword ptr [0x5ea518] rtcR8ValFromBstr
00569f9c  fsub qword ptr [0x401258] 
00569fa2  sub esp, 8 
00569fa5  fnstsw ax 
00569fa7  test al, 0xd 
00569fa9  jne 0x56a096 
00569faf  fstp qword ptr [esp] 
00569fb2  call dword ptr [0x5ea3ec] __vbaStrR8
00569fb8  mov edx, eax 
00569fba  lea ecx, [ebp - 0x34] 
00569fbd  call dword ptr [0x5ea4e8] __vbaStrMove
00569fc3  push eax 
00569fc4  push ebx 
00569fc5  call dword ptr [esi + 0x74] 
00569fc8  test eax, eax 
00569fca  jge 0x569fdb 
00569fcc  push 0x74 
00569fce  push 0x40e0fc 
00569fd3  push ebx 
00569fd4  push eax 
00569fd5  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569fdb  lea edx, [ebp - 0x34] 
00569fde  push edx 
00569fdf  lea eax, [ebp - 0x30] 
00569fe2  push eax 
00569fe3  push 2 
00569fe5  call dword ptr [0x5ea484] __vbaFreeStrList
00569feb  add esp, 0xc 
00569fee  lea ecx, [ebp - 0x3c] 
00569ff1  push ecx 
00569ff2  lea edx, [ebp - 0x38] 
00569ff5  push edx 
00569ff6  push 2 
00569ff8  call dword ptr [0x5ea300] __vbaFreeObjList
00569ffe  add esp, 0xc 
0056a001  mov dword ptr [ebp - 4], 0 
0056a008  wait  
0056a009  push 0x56a077 
0056a00e  jmp 0x56a05e 
0056a010  lea eax, [ebp - 0x34] 
0056a013  push eax 
0056a014  lea ecx, [ebp - 0x30] 
0056a017  push ecx 
0056a018  push 2 
0056a01a  call dword ptr [0x5ea484] __vbaFreeStrList
0056a020  add esp, 0xc 
0056a023  lea edx, [ebp - 0x50] 
0056a026  push edx 
0056a027  lea eax, [ebp - 0x4c] 
0056a02a  push eax 
0056a02b  lea ecx, [ebp - 0x48] 
0056a02e  push ecx 
0056a02f  lea edx, [ebp - 0x44] 
0056a032  push edx 
0056a033  lea eax, [ebp - 0x40] 
0056a036  push eax 
0056a037  lea ecx, [ebp - 0x3c] 
0056a03a  push ecx 
0056a03b  lea edx, [ebp - 0x38] 
0056a03e  push edx 
0056a03f  push 7 
0056a041  call dword ptr [0x5ea300] __vbaFreeObjList
0056a047  add esp, 0x20 
0056a04a  lea eax, [ebp - 0x70] 
0056a04d  push eax 
0056a04e  lea ecx, [ebp - 0x60] 
0056a051  push ecx 
0056a052  push 2 
0056a054  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056a05a  add esp, 0xc 
0056a05d  ret  
0056a05e  lea eax, [ebp - 0x94] 
0056a064  push eax 
0056a065  lea edx, [ebp - 0x2c] 
0056a068  push 0 
0056a06a  mov dword ptr [ebp - 0x94], edx 
0056a070  call dword ptr [0x5ea330] __vbaAryDestruct
0056a076  ret  
0056a077  mov eax, dword ptr [ebp + 8] 
0056a07a  mov ecx, dword ptr [eax] 
0056a07c  push eax 
0056a07d  call dword ptr [ecx + 8] 
0056a080  mov ecx, dword ptr [ebp - 0x14] 
0056a083  mov eax, dword ptr [ebp - 4] 
0056a086  pop edi 
0056a087  pop esi 
0056a088  mov dword ptr fs:[0], ecx 
0056a08f  pop ebx 
0056a090  mov esp, ebp 
0056a092  pop ebp 
0056a093  ret 4 
0056a096  jmp 0x40237c 
0056a09b  nop  
0056a09c  nop  
0056a09d  nop  
0056a09e  nop  
0056a09f  nop  
