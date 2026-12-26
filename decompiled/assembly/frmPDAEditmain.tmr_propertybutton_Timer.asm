00599490  push ebp 
00599491  mov ebp, esp 
00599493  sub esp, 0xc 
00599496  push 0x402376 
0059949b  mov eax, dword ptr fs:[0] 
005994a1  push eax 
005994a2  mov dword ptr fs:[0], esp 
005994a9  sub esp, 0x3c 
005994ac  push ebx 
005994ad  push esi 
005994ae  mov esi, dword ptr [ebp + 8] 
005994b1  push edi 
005994b2  mov eax, esi 
005994b4  and esi, 0xfffffffe 
005994b7  mov ecx, dword ptr [esi] 
005994b9  mov dword ptr [ebp - 0xc], esp 
005994bc  and eax, 1 
005994bf  mov dword ptr [ebp - 8], 0x401a30 
005994c6  push esi 
005994c7  mov dword ptr [ebp - 4], eax 
005994ca  mov dword ptr [ebp + 8], esi 
005994cd  call dword ptr [ecx + 4] 
005994d0  mov edx, dword ptr [esi] 
005994d2  xor eax, eax 
005994d4  push esi 
005994d5  mov dword ptr [ebp - 0x18], eax 
005994d8  mov dword ptr [ebp - 0x1c], eax 
005994db  mov dword ptr [ebp - 0x20], eax 
005994de  mov dword ptr [ebp - 0x24], eax 
005994e1  mov dword ptr [ebp - 0x28], eax 
005994e4  call dword ptr [edx + 0x318] 
005994ea  mov edi, dword ptr [0x5ea358] 
005994f0  push eax 
005994f1  lea eax, [ebp - 0x1c] 
005994f4  push eax 
005994f5  call edi 
005994f7  lea edx, [ebp - 0x18] 
005994fa  mov ebx, eax 
005994fc  mov ecx, dword ptr [ebx] 
005994fe  push edx 
005994ff  push ebx 
00599500  call dword ptr [ecx + 0x70] 
00599503  test eax, eax 
00599505  jge 0x599516 
00599507  push 0x70 
00599509  push 0x40e0fc 
0059950e  push ebx 
0059950f  push eax 
00599510  call dword ptr [0x5ea324] __vbaHresultCheckObj
00599516  mov eax, dword ptr [ebp - 0x18] 
00599519  push eax 
0059951a  push 0x410c94 
0059951f  call dword ptr [0x5ea3bc] __vbaStrCmp
00599525  mov ebx, eax 
00599527  neg ebx 
00599529  sbb ebx, ebx 
0059952b  neg ebx 
0059952d  lea ecx, [ebp - 0x18] 
00599530  neg ebx 
00599532  call dword ptr [0x5ea510] __vbaFreeStr
00599538  lea ecx, [ebp - 0x1c] 
0059953b  call dword ptr [0x5ea514] __vbaFreeObj
00599541  test bx, bx 
00599544  mov ecx, dword ptr [esi] 
00599546  push esi 
00599547  je 0x599604 
0059954d  call dword ptr [ecx + 0x324] 
00599553  push eax 
00599554  lea edx, [ebp - 0x28] 
00599557  push edx 
00599558  call edi 
0059955a  mov dword ptr [ebp - 0x34], eax 
0059955d  mov eax, dword ptr [esi] 
0059955f  push esi 
00599560  call dword ptr [eax + 0x360] 
00599566  push eax 
00599567  lea ecx, [ebp - 0x1c] 
0059956a  push ecx 
0059956b  call edi 
0059956d  mov ebx, eax 
0059956f  mov edx, dword ptr [ebx] 
00599571  lea eax, [ebp - 0x20] 
00599574  push eax 
00599575  push ebx 
00599576  call dword ptr [edx + 0x58] 
00599579  test eax, eax 
0059957b  jge 0x59958c 
0059957d  push 0x58 
0059957f  push 0x40c980 
00599584  push ebx 
00599585  push eax 
00599586  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059958c  mov eax, dword ptr [ebp - 0x20] 
0059958f  mov ecx, dword ptr [ebp - 0x34] 
00599592  push eax 
00599593  lea edx, [ebp - 0x24] 
00599596  mov dword ptr [ebp - 0x20], 0 
0059959d  mov ebx, dword ptr [ecx] 
0059959f  push edx 
005995a0  call edi 
005995a2  push eax 
005995a3  mov dword ptr [ebp - 0x4c], ebx 
005995a6  mov ebx, dword ptr [ebp - 0x34] 
005995a9  mov eax, dword ptr [ebp - 0x4c] 
005995ac  push ebx 
005995ad  call dword ptr [eax + 0x64] 
005995b0  test eax, eax 
005995b2  jge 0x5995c3 
005995b4  push 0x64 
005995b6  push 0x40d8e0 
005995bb  push ebx 
005995bc  push eax 
005995bd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005995c3  lea ecx, [ebp - 0x28] 
005995c6  push ecx 
005995c7  lea edx, [ebp - 0x24] 
005995ca  push edx 
005995cb  lea eax, [ebp - 0x1c] 
005995ce  push eax 
005995cf  push 3 
005995d1  call dword ptr [0x5ea300] __vbaFreeObjList
005995d7  mov ecx, dword ptr [esi] 
005995d9  add esp, 0x10 
005995dc  push esi 
005995dd  call dword ptr [ecx + 0x318] 
005995e3  push eax 
005995e4  lea edx, [ebp - 0x1c] 
005995e7  push edx 
005995e8  call edi 
005995ea  mov esi, eax 
005995ec  mov eax, dword ptr [esi] 
005995ee  push 0x410c94 
005995f3  push esi 
005995f4  call dword ptr [eax + 0x74] 
005995f7  test eax, eax 
005995f9  jge 0x5996c1 
005995ff  jmp 0x5996b2 
00599604  call dword ptr [ecx + 0x324] 
0059960a  push eax 
0059960b  lea edx, [ebp - 0x28] 
0059960e  push edx 
0059960f  call edi 
00599611  mov dword ptr [ebp - 0x34], eax 
00599614  mov eax, dword ptr [esi] 
00599616  push esi 
00599617  call dword ptr [eax + 0x364] 
0059961d  push eax 
0059961e  lea ecx, [ebp - 0x1c] 
00599621  push ecx 
00599622  call edi 
00599624  mov ebx, eax 
00599626  mov edx, dword ptr [ebx] 
00599628  lea eax, [ebp - 0x20] 
0059962b  push eax 
0059962c  push ebx 
0059962d  call dword ptr [edx + 0x58] 
00599630  test eax, eax 
00599632  jge 0x599643 
00599634  push 0x58 
00599636  push 0x40c980 
0059963b  push ebx 
0059963c  push eax 
0059963d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00599643  mov eax, dword ptr [ebp - 0x20] 
00599646  mov ecx, dword ptr [ebp - 0x34] 
00599649  push eax 
0059964a  lea edx, [ebp - 0x24] 
0059964d  mov dword ptr [ebp - 0x20], 0 
00599654  mov ebx, dword ptr [ecx] 
00599656  push edx 
00599657  call edi 
00599659  push eax 
0059965a  mov dword ptr [ebp - 0x50], ebx 
0059965d  mov ebx, dword ptr [ebp - 0x34] 
00599660  mov eax, dword ptr [ebp - 0x50] 
00599663  push ebx 
00599664  call dword ptr [eax + 0x64] 
00599667  test eax, eax 
00599669  jge 0x59967a 
0059966b  push 0x64 
0059966d  push 0x40d8e0 
00599672  push ebx 
00599673  push eax 
00599674  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059967a  lea ecx, [ebp - 0x28] 
0059967d  push ecx 
0059967e  lea edx, [ebp - 0x24] 
00599681  push edx 
00599682  lea eax, [ebp - 0x1c] 
00599685  push eax 
00599686  push 3 
00599688  call dword ptr [0x5ea300] __vbaFreeObjList
0059968e  mov ecx, dword ptr [esi] 
00599690  add esp, 0x10 
00599693  push esi 
00599694  call dword ptr [ecx + 0x318] 
0059969a  push eax 
0059969b  lea edx, [ebp - 0x1c] 
0059969e  push edx 
0059969f  call edi 
005996a1  mov esi, eax 
005996a3  mov eax, dword ptr [esi] 
005996a5  push 0x410274 
005996aa  push esi 
005996ab  call dword ptr [eax + 0x74] 
005996ae  test eax, eax 
005996b0  jge 0x5996c1 
005996b2  push 0x74 
005996b4  push 0x40e0fc 
005996b9  push esi 
005996ba  push eax 
005996bb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005996c1  lea ecx, [ebp - 0x1c] 
005996c4  call dword ptr [0x5ea514] __vbaFreeObj
005996ca  mov dword ptr [ebp - 4], 0 
005996d1  push 0x5996fe 
005996d6  jmp 0x5996fd 
005996d8  lea ecx, [ebp - 0x18] 
005996db  call dword ptr [0x5ea510] __vbaFreeStr
005996e1  lea ecx, [ebp - 0x28] 
005996e4  push ecx 
005996e5  lea edx, [ebp - 0x24] 
005996e8  push edx 
005996e9  lea eax, [ebp - 0x20] 
005996ec  push eax 
005996ed  lea ecx, [ebp - 0x1c] 
005996f0  push ecx 
005996f1  push 4 
005996f3  call dword ptr [0x5ea300] __vbaFreeObjList
005996f9  add esp, 0x14 
005996fc  ret  
005996fd  ret  
005996fe  mov eax, dword ptr [ebp + 8] 
00599701  mov edx, dword ptr [eax] 
00599703  push eax 
00599704  call dword ptr [edx + 8] 
00599707  mov ecx, dword ptr [ebp - 0x14] 
0059970a  mov eax, dword ptr [ebp - 4] 
0059970d  pop edi 
0059970e  pop esi 
0059970f  mov dword ptr fs:[0], ecx 
00599716  pop ebx 
00599717  mov esp, ebp 
00599719  pop ebp 
0059971a  ret 4 
0059971d  nop  
0059971e  nop  
0059971f  nop  
